echo "Clearing data"
rm -rf ./data/*
rm -rf ./data-replica/*
docker-compose down

docker-compose up -d  postgres_master

echo "Starting postgres_master node..."
sleep 40  # Waits for master note start complete

echo "Prepare replica config..."
docker exec -it postgres_master sh /etc/postgresql/init-script/init.sh
echo "Restart master node"
docker-compose restart postgres_master
sleep 15

echo "Starting replica node..."
docker-compose up -d  postgres_replica
sleep 15  # Waits for note start complete

echo "Done"
