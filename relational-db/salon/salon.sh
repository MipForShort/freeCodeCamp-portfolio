#!/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"

echo -e "\n~~~~~ MY SALON ~~~~~"
echo -e "\nWelcome to My Salon, how can I help you?\n"

MAIN_MENU()
{
  if [[ $1 ]]
  then
    echo -e "\n$1\n"
  fi

  SERVICES="$($PSQL "SELECT service_id, name FROM services ORDER BY service_id;")"

  echo "$SERVICES" | while read SERVICE_ID BAR SERVICE_NAME
  do
    echo "$SERVICE_ID) $SERVICE_NAME"
  done

  read SERVICE_ID_SELECTED

  # validate input
  SERVICE_ID_VALID=$($PSQL "SELECT service_id FROM services WHERE service_id=$SERVICE_ID_SELECTED;")

  if [[ -z $SERVICE_ID_VALID ]]; then
    MAIN_MENU "Please enter a valid option."
  else
    APPOINTMENT_MENU $SERVICE_ID_SELECTED
  fi
}

APPOINTMENT_MENU() {
  SERVICE_ID_SELECTED=$1

  # ask for phone
  echo -e "\nWhat's your phone number?"
  read CUSTOMER_PHONE

  # check if it exists
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE';")

  # if not found
  if [[ -z $CUSTOMER_NAME ]]; then
    echo -e "\nWhat's your name?"
    read CUSTOMER_NAME
    INSERT_CUSTOMER=$($PSQL "INSERT INTO customers(phone,name) VALUES('$CUSTOMER_PHONE','$CUSTOMER_NAME');")
  fi

  # customer_id
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE';")

  # hour
  echo -e "\nWhat time would you like your appointment?"
  read SERVICE_TIME

  # insert appointment
  INSERT_APPT=$($PSQL "INSERT INTO appointments(customer_id,service_id,time) VALUES($CUSTOMER_ID,$SERVICE_ID_SELECTED,'$SERVICE_TIME');")

  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED;")

  echo -e "\nI have put you down for a$SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME.\n"
}

MAIN_MENU
