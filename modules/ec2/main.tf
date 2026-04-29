provider "aws" {
  region = var.region # Mumbai region 
}

resource "aws_instance" "web" {
  count         = var.instance_count
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id = var.subnet_ids[count.index]
  key_name = var.key_name
  associate_public_ip_address = true


  tags = {
    Name = "web-${count.index}"
  }

user_data = <<-EOF
              #!/bin/bash
              sudo apt update -y
              sudo apt install nginx -y
              sudo systemctl start nginx
              sudo systemctl enable nginx
              echo "Hello from web-${count.index}" > /var/www/html/index.html
              EOF


}
