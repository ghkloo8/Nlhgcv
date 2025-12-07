FROM ubuntu:22.04

ENV RESOLUTION=1920x1080
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    openbox \
    x11-xserver-utils \
    xvfb \
    firefox \
    novnc \
    websockify \
    wget \
    python3 \
    python3-pip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Configurer Openbox
RUN mkdir -p /root/.config/openbox \
    && echo "openbox-session &" > /root/.xinitrc

EXPOSE 80

# Script de démarrage
CMD ["bash", "-c", "Xvfb :0 -screen 0 ${RESOLUTION}x24 & openbox-session & websockify --web=/usr/share/novnc/ 80 localhost:5900"]
