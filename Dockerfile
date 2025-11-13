FROM ubuntu:22.04

# Evitar preguntas de instalación
ENV DEBIAN_FRONTEND=noninteractive

# Actualizar paquetes e instalar:
# - openssh-server → para conexión SSH
# - nginx → para servir index.html
RUN apt-get update && \
    apt-get install -y openssh-server nginx && \
    mkdir -p /var/run/sshd

# Copiar tu página HTML
COPY site/index.html /var/www/html/index.html

# Exponer puertos
EXPOSE 22
EXPOSE 80

# Iniciar nginx y sshd juntos
CMD service nginx start && /usr/sbin/sshd -D
