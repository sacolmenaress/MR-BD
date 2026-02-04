# Modelo Relacional utilizado para ejemplos en clase 

## Tablas 
Contiene las siguientes tablas:
>Para ver la estructura de las tablas, se puede usar la herramienta pgAdmin o DBeaver
### Tablas independientes

- Pais
- Idioma
- Genero

### Tablas principales

- Usuario
- Anime

### Tablas dependientes de Anime

- Temporada
- Episodio
- GeneroAnime

### Tablas de relación

- Watchlist
- Subtítulo
- Preferencia
- Pago
- Recomendación

### Tablas de Recursos

- Subtítulo
- Doblaje

# Instrucciones de uso
>REQUISITO: tener Docker Desktop instalado en su computadora 

## Clonar el repositorio
Puedes clonar el repositorio con el siguiente comando:
```bash
git clone https://github.com/usuario/repositorio.git
```

1. Para iniciar su ejecución, debe abrir la terminal en la carpeta raíz del proyecto (donde se encuentra clonado el repositorio) y ejecutar el siguiente comando:
```bash
docker-compose up -d
```
2. Para la conexión, usar los siguientes datos:
- Host: localhost
- Puerto: 5432
- Usuario: user
- Contraseña: password*
- Base de datos: mr_bd


## Acceder a la base de datos (modo consola)
Ejecuta en la terminal el siguiente comando:
```bash
docker exec -it mr_bd psql -U user -d mr_bd
```

Una vez dentro, verás que el cursor cambia a `mr_bd=#` 

Ahora puedes ejecutar comandos de SQL para interactuar con la base de datos.

Por ejemplo: 
``` bash
SELECT * FROM Usuario;
```

### Algunos comandos especiales 
- `\dt`: lista todas las tablas
- `\d <nombre_tabla>`: describe la estructura de una tabla
- `\q`: cierra la consola
- `\!clear`: limpia la consola

# Comandos útiles sobre el contenedor
### Apagar
```bash
docker-compose stop
```
Esto detiene el contenedor, pero los datos persisten si configuraste volúmenes.

### Encender
```bash
docker-compose start
```
Esto enciende el contenedor, manteniendo los datos persistidos.
Y luego puedes acceder a la base de datos para interactuar con ella con el comando:
```bash
docker exec -it mr_bd psql -U user -d mr_bd
```


### Reiniciar
```bash
docker-compose restart
```
Esto reinicia el contenedor, manteniendo los datos persistidos.

### Borrar todo 
Si dañaste la data haciendo pruebas y quieres volver al estado original (limpio):
```bash
docker-compose down -v
docker-compose up -d
```


# Conexión con herramientas gráficas
## pgAdmin

1. Abrir pgAdmin.

2. Clic derecho en "Servers" -> Register -> Server...

3. En la pestaña "General", colocar un nombre.

4. En la pestaña "Connection":
```bash
- Host: localhost
- Puerto: 5432
- Usuario: user
- Contraseña: password*
- Base de datos: mr_bd
```

5. Clic en Save.

## Problemas comunes
- Error: `"Connection refused"`
 Asegúrate de que el contenedor esté corriendo. 
 Ejecuta en la terminal:
 ```bash
 docker ps 
 ```
Si no sale nada, ejecuta docker-compose up -d de nuevo

- Error: `"Role does not exist"`
Verifica que escribiste el usuario (user) y la contraseña (password) exactamente como están en el archivo docker-compose.yml.
