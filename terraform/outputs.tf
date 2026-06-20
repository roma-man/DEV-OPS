output "public_ip" {
  description = "Public IP of WireGuard gateway"

  value = aws_instance.wireguard_gateway.public_ip

}


output "instance_id" {

  value = aws_instance.wireguard_gateway.id

}

output "ssh_command" {

  value = "ssh ubuntu@${aws_instance.wireguard_gateway.public_ip}"

}
