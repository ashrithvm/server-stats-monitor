# Dockerfile
FROM ubuntu:22.04

# Set argument
ARG DEBIAN_FRONTEND=noninteractive

# Update system and install required packages
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y \
    openssh-server \
    sudo \
    bc \
    net-tools \
    procps \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Create SSH directory
RUN mkdir /var/run/sshd

# Create a non-root user with sudo privileges
RUN useradd -rm -d /home/devops -s /bin/bash -g root -G sudo -u 1000 devops && \
    echo 'devops:devops123' | chpasswd && \
    echo 'root:root123' | chpasswd

# Configure SSH
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed 's@session\s*required\s*pam_loginuid.so@session optional pam_loginuid.so@g' -i /etc/pam.d/sshd

# Copy the server stats script
COPY scripts/server-stats.sh /usr/local/bin/server-stats.sh
RUN chmod +x /usr/local/bin/server-stats.sh

# Create some dummy processes for testing (optional)
RUN echo '#!/bin/bash\nwhile true; do sleep 1; done' > /usr/local/bin/dummy-process.sh && \
    chmod +x /usr/local/bin/dummy-process.sh

# Expose SSH port
EXPOSE 22

# Start SSH service
CMD ["/usr/sbin/sshd", "-D"]
