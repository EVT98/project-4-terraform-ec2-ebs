# Deployind EC2 instance in the first private subnet
resource "aws_instance" "instance-1" {
  ami               = data.aws_ami.ami.id
  availability_zone = var.AZ
  instance_type     = var.instance-type
  key_name          = aws_key_pair.keypair.key_name
  vpc_security_group_ids = [aws_security_group.ec2-sg.id]
  user_data = file("userdata.sh")
  tags = {
    Name = "instance-1"
    Env  = "dev"
  }
}