#!/bin/bash

wget "https://www.adminer.org/latest.php" -O /var/www/html/adminer.php
chown -R www-data:www-data /var/www/html/adminer.php
chmod 644 /var/www/html/adminer.php

cd /var/www/html

php -S "0.0.0.0:80"
