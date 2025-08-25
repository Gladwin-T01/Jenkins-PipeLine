FROM jenkins/jenkins:lts

USER root
RUN apt-get update && apt-get install -y curl gnupg ca-certificates && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - \
    && apt-get update && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

# Vercel CLI (only if you want Jenkins to deploy)
RUN npm install -g vercel

# Back to jenkins user
USER jenkins


# Preinstall core plugins for pipeline + GitHub + credentials
COPY plugins.txt /usr/share/jenkins/ref/plugins.txt
RUN jenkins-plugin-cli --plugin-file /usr/share/jenkins/ref/plugins.txt