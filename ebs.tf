resource "aws_ebs_volume" "ebs-volume" {
  availability_zone = var.AZ
  size              = 4

  tags = {
    Name = "terraform-ebs-volume"
    Env  = "dev"
  }
}

resource "aws_volume_attachment" "ebs_att" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.ebs-volume.id
  instance_id = aws_instance.instance-1.id
}