docker-compose down
docker-compose up --build -d
sleep 15
./create_bd_structure.sh
#python create_bd_structure.py
