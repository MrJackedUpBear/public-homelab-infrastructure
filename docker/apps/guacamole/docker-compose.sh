docker run --name guacamole --network=guac_network --mount source=initdb,target=/opt/guacamole/extensions/guacamole-auth-jdbc/mysql/schema:ro --env-file .env -d -p 8080:8080 guacamole/guacamole
