#!/bin/bash
# Linux әкімшіліктендіру негіздері – 10 тапсырма

# 1. Қолданушы қосу
sudo useradd webuser
sudo passwd webuser
sudo usermod -aG sudo webuser
sudo id webuser

# 2. Пайдаланушы топтарын басқару
sudo groupadd devteam
sudo usermod -aG devteam webuser
groups webuser

# 3. Файл жүйесін кеңейту
df -h
sudo lvextend -L +2G /dev/mapper/ubuntu--vg-ubuntu--lv
sudo resize2fs /dev/mapper/ubuntu--vg-ubuntu--lv

# 4. Логтар және шабуылдан қорғау
cd /var/log
sudo tail -n 20 auth.log
sudo less syslog
sudo ufw enable
sudo ufw status
sudo fail2ban-client status

# 5. Желілік конфигурация
ip addr
ip route
ping -c 4 google.com
nmcli connection show

# 6. Қызметтерді басқару
sudo systemctl start apache2
sudo systemctl status apache2
sudo systemctl stop apache2

# 7. Автоматты стартқа қосу
sudo systemctl enable apache2
sudo systemctl disable apache2
sudo systemctl list-unit-files --type=service | grep enabled

# 8. Жүктелу параметрлері
cat /etc/fstab
sudo update-grub
sudo blkid

# 9. Жад пен CPU бақылау
top
free -h
vmstat 2 5
iostat 2 5

# 10. Қауіпсіздік негіздері
sudo chmod 700 /home/webuser
sudo chown -R webuser:webuser /home/webuser
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw status verbose
