#borrado de reglas
ufw reset

#activar ufw
ufw enable

#desactivar ufw
#ufw disable

#Politica restrictiva
ufw default deny incoming
ufw default allow outgoing

#Conexiones desde anfitrion
ufw allow from 10.11.0.79 to any port 22 proto tcp #SFTP y SSH
ufw allow from 10.11.0.79 to any port 445 proto tcp #SMB
ufw allow from 10.11.0.79 to any port 161 proto udp #SNMP

#Rango de Puertos
ufw allow from 10.11.0.79 to any port 31010:31110 proto tcp

ufw allow from 10.11.0.79 to any port 50505:50509 proto tcp
ufw allow from 10.11.0.79 to any port 50505:50509 proto udp

#Puertos abiertos para ip 172.16.2.201
ufw allow from 172.16.2.201 to any port 4444 proto udp

#Los puertos 139 y 445 no son seguros de abrir, porque, desde fuera de la LAN abre puertas enormes a malware y accesos no autorizados.
#Y porque historicamente ha sido muy atacada por ejemplo con WannaCry

#El puerto 3389 es un puerto recurrente para ataques de fuerza bruta

ufw allow 25/tcp #SMTP
ufw allow 143/tcp #IMAP
ufw allow 110/tcp #POP3

#Conexiones desde la subred 10.11.0.0 al puerto 3306
ufw allow from 10.11.0.0 to any port 3306 proto tcp

#ver reglas
ufw status
