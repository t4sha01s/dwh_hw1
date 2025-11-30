docker-compose down
docker-compose up --build -d
sleep 15
ping -n 15 localhost
python create_bd_structure.py
