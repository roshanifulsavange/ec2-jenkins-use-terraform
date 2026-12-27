resource "aws_instance" "roshani" {
    ami           = "ami-0e3c0368ae603fc18"
    instance_type = "t3.micro"
    user_data = <<-EOF
    #!/bin/bash

    apt-get update -y

    # Install Java 21
    apt-get install -y fontconfig openjdk-21-jre wget

    # Add Jenkins repository
    mkdir -p /etc/apt/keyrings

    wget -O /etc/apt/keyrings/jenkins-keyring.asc \
      https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key

    echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
      > /etc/apt/sources.list.d/jenkins.list

    # Install Jenkins
    apt-get update -y
    apt-get install -y jenkins

    # Start Jenkins
    systemctl enable jenkins
    systemctl start jenkins

  EOF
    

    tags = {
        Name = "roshani-instance"
        
    } 
       
  
}
