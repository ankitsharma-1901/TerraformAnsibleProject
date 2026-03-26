provider "aws" {
  region = "us-east-1"
}

data "aws_key_pair" "ansiblelearn" {
  key_name = "ansiblelearn"
}

resource "aws_instance" "myec2" {
  count         = 2
  ami           = "ami-01816d07b1128cd2d"
  instance_type = "t2.micro"
  key_name      = data.aws_key_pair.ansiblelearn.key_name

  tags = {
    Name = "testec2-${count.index + 1}"
  }

}

# Output block to gather all IPs
output "instance_ips" {
  value = aws_instance.myec2[*].public_ip
}

# Use a null_resource to run the shell script after instances are created
resource "null_resource" "run_commands" {
  depends_on = [aws_instance.myec2]

  provisioner "local-exec" {
    command = "bash ~/cicd-project/commands.sh ${join(" ", aws_instance.myec2[*].public_ip)}"
  }
}




