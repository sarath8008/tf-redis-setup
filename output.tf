output "redis_instance_id" {
  description = "Redis EC2 Instance ID"
  value       = module.redis_ec2.instance_id
}

output "redis_instance_ip" {
  description = "Redis EC2 Instance Public IP"
  value       = module.redis_ec2.public_ip
}

