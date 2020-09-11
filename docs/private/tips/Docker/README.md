### Usefull Docker commands

Get running containers
```
docker ps
```

Remove all stopped containers
```
docker rm $(docker ps -a -q)
```

Stop all running containers
```
docker stop $(docker ps -a -q)
```

Logs
```
docker service logs excalibur-4-router

docker logs --since 24h --timestamps [CONTAINER NAME/ID]
docker logs --tail 50 --follow --timestamps [CONTAINER NAME/ID]
```

Attach container bash (Detach with CTRL+D or CTRL+P+Q)
```
docker exec -it [CONTAINER NAME/ID] /bin/bash
```

CLI connect to DB service
v3.3.X db
```
docker exec -ti exc_exc-db.1.$(docker service ps -f 'name=exc_exc-db' exc_exc-db -q --no-trunc | head -n1) /bin/bash
```

v3.5 db
```
docker exec -ti exc_excalibur-35-db.1.$(docker service ps -f 'name=exc_excalibur-35-db' exc_excalibur-35-db -q --no-trunc | head -n1) /bin/bash
```

mysql CLI *(ask devops guys for DB password)*
```
mysql -uroot -p
```
