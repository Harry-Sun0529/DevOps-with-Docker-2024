#!/bin/sh

# Check if the correct number of arguments was passed
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <GitHub repository> <Docker Hub repository>"
    exit 1
fi

# Parse GitHub repository argument
GITHUB_REPO=$1
REPO_NAME=$(basename $GITHUB_REPO)

# Parse Docker Hub repository argument
DOCKER_HUB_REPO=$2

# Clone the GitHub repository or pull the latest changes if it already exists
if [ -d "$REPO_NAME" ]; then
    echo "Repository $REPO_NAME already exists. Pulling latest changes."
    cd $REPO_NAME
    git pull
    if [ $? -ne 0 ]; then
        echo "Failed to pull latest changes."
        exit 1
    fi
else
    echo "Cloning GitHub repository: $GITHUB_REPO"
    git clone https://github.com/$GITHUB_REPO.git
    if [ $? -ne 0 ]; then
        echo "Failed to clone repository."
        exit 1
    fi
    cd $REPO_NAME
fi

# Change into the repository directory
cd $REPO_NAME

# Build the Docker image
echo "Building Docker image: $DOCKER_HUB_REPO"
docker build -t $DOCKER_HUB_REPO .

if [ $? -ne 0 ]; then
    echo "Failed to build Docker image."
    exit 1
fi

# Log in to Docker Hub
# 登录到 Docker Hub
echo "Logging in to Docker Hub"
echo "$DOCKER_PWD" | docker login --username "$DOCKER_USER" --password-stdin
if [ $? -ne 0 ]; then
    echo "Docker login failed."
    exit 1
fi

# Push the image to Docker Hub
echo "Pushing Docker image to Docker Hub: $DOCKER_HUB_REPO"
docker push $DOCKER_HUB_REPO

if [ $? -ne 0 ]; then
    echo "Failed to push Docker image."
    exit 1
fi

echo "Script completed successfully."
