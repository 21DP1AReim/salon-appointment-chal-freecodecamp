#!/bin/bash
PSQL='psql -X --username=freecodecamp --dbname=salon --tuples-only -c'

#echo $($PSQL "SELECT * FROM services")

GET_SERVICES(){
  AVAILABLE_SERVICES=$($PSQL "SELECT service_id, name FROM services")
  echo -e "\nHere are the services we have available:"
  echo "$AVAILABLE_SERVICES" | while read SERVICE_ID BAR NAME
  do
    echo "$SERVICE_ID) $NAME"
  done
}


GET_SERVICES
read SERVICE_ID_SELECTED

SERVICE_AVAILABILITY=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")

while [[ -z $SERVICE_AVAILABILITY ]]
do
  echo -e "\nService $SERVICE_ID_SELECTED doesn't exist, try again"
  GET_SERVICES
  read SERVICE_ID_SELECTED
  SERVICE_AVAILABILITY=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")
done


echo -e '\nEnter your phone number:'
read CUSTOMER_PHONE


CUSTOMER_INFO=$($PSQL "SELECT customer_id, name from customers where phone = '$CUSTOMER_PHONE'")

if [[ -z $CUSTOMER_INFO ]]
then
  echo -e '\nNo such customer exists, please enter your name to create a new customer: '
  read CUSTOMER_NAME

  CUSTOMER_INSERT=$($PSQL "INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME','$CUSTOMER_PHONE')")
fi

echo -e '\nEnter time of service'
read SERVICE_TIME


CUSTOMER_ID=$($PSQL "SELECT customer_id from customers where phone='$CUSTOMER_PHONE'")
CUSTOMER_NAME=$($PSQL "SELECT name from customers where phone='$CUSTOMER_PHONE'")
SERVICE_NAME=$($PSQL "SELECT name from services where service_id=$SERVICE_ID_SELECTED")
APPOINTMENT_INSERT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) values($CUSTOMER_ID,$SERVICE_ID_SELECTED,'$SERVICE_TIME')")

echo -e "I have put you down for a$SERVICE_NAME at $SERVICE_TIME,$CUSTOMER_NAME."





