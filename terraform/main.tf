resource "aws_instance" "my_instance" {
  ami           = "ami-0e001c9271cf7f3b9" # ✅ Ubuntu 22.04 AMI for eu-north-1
  instance_type = var.instance_type
  key_name      = "my-ec2-key" # 🔑 Replace with your actual EC2 key pair name

  user_data = file("${path.module}/user_data.tpl")

  tags = {
    Name = "CineScopeServer"
  }
}
