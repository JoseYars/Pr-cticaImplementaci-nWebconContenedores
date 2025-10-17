#!/bin/bash

# Iniciar todos los servicios de XAMPP (Apache, MySQL)
/opt/lampp/lampp start

echo "Esperando a que MySQL inicie..."

# Esperar a que el servicio MySQL esté listo
# Usamos mysqladmin (parte de XAMPP) para hacer ping al servidor
while ! /opt/lampp/bin/mysqladmin ping -hlocalhost --user=root &> /dev/null; do
    sleep 1
done

echo "MySQL iniciado. Creando DB 'taller_redes' e importando schema..."

# 1. Crear la base de datos 'taller_redes' (como definimos en db.php)
/opt/lampp/bin/mysql -u root -e "CREATE DATABASE IF NOT EXISTS taller_redes;"

# 2. Importar el schema en la nueva base de datos
/opt/lampp/bin/mysql -u root taller_redes < /schema.sql

echo "Setup completado. El servidor está listo."

# Mantenemos el contenedor corriendo mostrando los logs de Apache
# Esto es crucial para que el contenedor no se detenga.
tail -f /opt/lampp/logs/error_log