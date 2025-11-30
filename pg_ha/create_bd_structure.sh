#!/bin/bash

HOST="localhost"
PORT="5000"
USER="postgres"
PASS="postgres"
export PGPASSWORD=$PASS

CMD="psql -h $HOST -p $PORT -U $USER"

create_db() {
    DB_NAME=$1
    echo "Create DB $DB_NAME"
    $CMD -d postgres -c "DROP DATABASE IF EXISTS $DB_NAME;"
    $CMD -d postgres -c "CREATE DATABASE $DB_NAME;"
}

init_db() {
    DB_NAME=$1
    SCRIPT_FILE=$2
    echo "Init DB $DB_NAME: $SCRIPT_FILE"
    $CMD -d $DB_NAME -f "$SCRIPT_FILE"
}

create_db "user_service_db"
init_db "user_service_db" "./db-stru/002_user_service_db.sql"
create_db "order_service_db"
init_db "order_service_db" "./db-stru/003_order_service_db.sql"
create_db "logistics_service_db"
init_db "logistics_service_db" "./db-stru/004_logistics_service_db.sql"
init_db "order_service_db" "./db-stru/005-cohort-analysis-view.sql"

unset PGPASSWORD