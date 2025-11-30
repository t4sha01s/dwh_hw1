import psycopg2

def create_db(db_name):    # создание баз данных
    print("Create DB " + db_name)
    try:
        conn = psycopg2.connect('postgresql://postgres:postgres@localhost:5000')
        conn.autocommit = True
        cursor = conn.cursor()
        cursor.execute("DROP DATABASE IF EXISTS " + db_name)
        cursor.execute("CREATE DATABASE " + db_name)
        conn.close()

    except psycopg2.Error as e:
        print(f"Database error: {e}")

    return


def init_db(db_name, sqlscript_name):    # создание таблиц
    print("Init DB " + db_name + ": " + sqlscript_name)
    try:
        conn = psycopg2.connect('postgresql://postgres:postgres@localhost:5000/' + db_name)
        cursor = conn.cursor()
        with open(sqlscript_name, "r", encoding='utf-8') as file:
            cmd = file.read()
        file.close()
        cursor.execute(cmd)
        conn.commit()
        conn.close()

    except psycopg2.Error as e:
        print(f"Database error: {e}")

    return



create_db("user_service_db")
init_db("user_service_db", "./db-stru/002_user_service_db.sql")

create_db("order_service_db")
init_db("order_service_db", "./db-stru/003_order_service_db.sql")

create_db("logistics_service_db")
init_db("logistics_service_db", "./db-stru/004_logistics_service_db.sql")

init_db("order_service_db", "./db-stru/005-cohort-analysis-view.sql")
