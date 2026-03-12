#Creating Web Server Security Group


resource "aws_security_group" "web_sg" {
  name = "web-server-security-group"
  description = "Allow HTTP traffic to web server"
  vpc_id = aws_vpc.main.id

  #Inbound Rules
  

  ingress {

    from_port = 80
    to_port = 80
    protocol = "tcp"

    #Allow Traffic From Any IP Address
    cidr_blocks = ["0.0.0.0/0"]
  }

  #Outbound Rules


  egress {

    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
}


#EC2 Instance And Nginx Startup Script (user_data)

resource "aws_instance" "web_server" {

  #Amazon Linux AMI
  ami = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"
  subnet_id = aws_subnet.public_subnet.id

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]


  #User Data Script

  user_data = file("../scripts/install-nginx.sh")
  tags = {
    Name = "reliability-web-server"
  }

}