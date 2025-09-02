resource "aws_instance" "web" {
  ami           = "ami-00ca32bbc84273381"
  instance_type = lookup(var.instance_type,terraform.workspace)
#   vpc_security_group_ids = [aws_security_group.roboshop-all.id]  # this means list

  tags = {
    Name = "Helloterraform"  # this will be our instance name 
  }
}