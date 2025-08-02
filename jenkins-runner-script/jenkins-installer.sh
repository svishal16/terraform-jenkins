#!/bin/bash

# Update system
sudo apt-get update

# Install full Java JDK (not headless)
sudo apt install openjdk-17-jdk -y

# Wait for system to settle
sleep 30

# Add Jenkins repository key
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | sudo tee /usr/share/keyrings/jenkins-keyring.asc > /dev/null

# Add Jenkins repository
echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

# Update package list
sudo apt-get update

# Install Jenkins
sudo apt install jenkins -y

# Start and enable Jenkins service
sudo systemctl start jenkins
sudo systemctl enable jenkins

# Wait for Jenkins to initialize
sleep 60

# Install Terraform
wget https://releases.hashicorp.com/terraform/1.6.5/terraform_1.6.5_linux_amd64.zip
sudo apt install unzip -y
unzip terraform_1.6.5_linux_amd64.zip
sudo mv terraform /usr/local/bin/
rm terraform_1.6.5_linux_amd64.zip

# Verify installations
echo "Java version:"
java -version
echo "Jenkins status:"
sudo systemctl status jenkins --no-pager
echo "Terraform version:"
terraform version
