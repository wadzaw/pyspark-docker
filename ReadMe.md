
#RUN JUPYTER SERVER WITH PYSPARK
docker-compose run -p 8888:8888 pyspark jupyter notebook --ip=0.0.0.0 --port=8888 --no-browser --allow-root


#EDIT DOCKERFILE AND DOCKER-COMPOSE.YML THEN BUILD THE BLUEPRINT IMAGE
docker-compose build

#RUN A CONTAINER (instance of the image) IN DETACHED MODE (to free the terminal)
docker-compose up -d

#IN A NEW TERMINAL : MONITOR DOCKER LOGS
docker logs -f pyspark-container