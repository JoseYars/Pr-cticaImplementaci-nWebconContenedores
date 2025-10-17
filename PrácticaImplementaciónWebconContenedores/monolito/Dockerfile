# Usamos una imagen base de XAMPP mantenida por Bitnami
FROM tomsik68/xampp:8

# Copiamos el código fuente de tu aplicación (index.php, db.php, etc.)
# La ruta /opt/lampp/htdocs/ es la misma que en la imagen anterior
COPY ../src/ /opt/lampp/htdocs/

# Copiamos el script SQL para crear la tabla 'usuarios'
COPY ../schema.sql /schema.sql

# Copiamos el script de configuración que iniciará los servicios
COPY monolito/setup.sh /setup.sh

# Damos permisos de ejecución al script de setup
RUN chmod +x /setup.sh

# Exponemos el puerto 80 (Apache) y 3306 (MySQL)
EXPOSE 80 8080 443
EXPOSE 3306

# El CMD ejecutará nuestro script para iniciar servicios
# e importar la base de datos.
CMD ["/setup.sh"]