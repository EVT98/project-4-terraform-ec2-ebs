output "public_ip" {
  value = aws_instance.instance-1.public_ip
}

output "public_dns" {
  value = aws_instance.instance-1.public_dns
}

output "ssh-command" {
  value = "ssh -i ${aws_key_pair.keypair.key_name}.pem ec2-user@${aws_instance.instance-1.public_ip}"
}