# Use Ubuntu as base for better VNC support
FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# Install Java, VNC, and desktop environment
RUN apt-get update && apt-get install -y \
    openjdk-11-jdk \
    xfce4 \
    xfce4-goodies \
    tightvncserver \
    websockify \
    git \
    wget \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install noVNC
RUN git clone https://github.com/novnc/noVNC.git /opt/novnc \
    && git clone https://github.com/novnc/websockify /opt/novnc/utils/websockify

# Create working directory
WORKDIR /app

# Copy Java source files
COPY src/*.java /app/

# Compile Java game
RUN javac *.java

# Create VNC setup script
RUN mkdir -p /root/.vnc
RUN echo "#!/bin/sh\n\
xrdb $HOME/.Xresources\n\
startxfce4 &" > /root/.vnc/xstartup
RUN chmod +x /root/.vnc/xstartup

# Set VNC password
RUN echo "password" | vncpasswd -f > /root/.vnc/passwd
RUN chmod 600 /root/.vnc/passwd

# Create startup script
RUN echo '#!/bin/bash\n\
echo "Starting VNC server..."\n\
vncserver :1 -geometry 800x600 -depth 24 -localhost no\n\
echo "Starting Snake Game..."\n\
export DISPLAY=:1\n\
java SnakeGame &\n\
echo "Starting noVNC web server..."\n\
/opt/novnc/utils/novnc_proxy --vnc localhost:5901 --listen 6080\n\
' > /app/start.sh
RUN chmod +x /app/start.sh

# Expose VNC and noVNC ports
EXPOSE 5901 6080

CMD ["/app/start.sh"]
