# a) Қолданушы қосу, пароль беру, топқа қосу
sudo useradd webuser
sudo passwd webuser
sudo usermod -aG www-data webuser

# b) Веб-директорияға жазу құқығын беру
sudo chown -R webuser:www-data /var/www/html
sudo chmod -R 775 /var/www/html

# c) Қауіпсіздік шаралары
sudo chmod -R 700 /home/webuser
sudo ufw enable
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
