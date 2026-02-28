# This module block invokes the EC2 module. In development you can point at a
# local copy; when the EC2 module is published to GitHub you switch the source
# to the repo URL and pin a tag.  Example:
#
# module "redis_ec2" {
#   source = "git::https://github.com/youruser/tf-ec2-instance-creation.git//?ref=v0.1.0"
#   #                      └─────────────┘  └───────────┘
#                      repo URL prefix       tag or branch
#
#   # If the module lives in a subdirectory inside the repo add a path before
#   # the ?ref, e.g. `...git//modules/ec2?ref=v0.1.0`.
# }
#
# The workflow is:
#   1. commit & push your EC2 module, bump the version and tag it (git tag v0.1.0)
#   2. update this source string to include `?ref=v0.1.0`
#   3. `terraform init` will fetch that exact tag
#   4. bump/tag again in EC2 repo for future updates and adjust the ref here.

module "redis_ec2" {
  source = "git::https://github.com/sarath8008/tf-ec2-instance-creation.git?ref=v0.2.3"

  instance_name      = "redis-server"
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  key_name           = var.key_name
  subnet_id          = var.subnet_id
  security_group_ids = var.security_group_ids

  user_data = <<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo amazon-linux-extras install redis6 -y
              sudo systemctl enable redis
              sudo systemctl start redis
              EOF
}