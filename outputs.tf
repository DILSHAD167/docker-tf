output "aws_vpc_id" {
  value = data.aws_vpc.existing.id
}
output "aws_subnet_id" {
  value = data.aws_subnet.existing.id
}
output "aws_security_group_id" {
  value = aws_security_group.name.id
}
output "aws_instance_id" {
  value = aws_instance.web.id
}
output "aws_instance_public_ip" {
  value = aws_instance.web.public_ip
}
