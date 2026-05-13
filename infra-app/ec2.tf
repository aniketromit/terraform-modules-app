#Key Pair (login)
resource aws_key_pair my_key {
    key_name = "${var.env}-infra-app-key"
    public_key = file("${var.env}-infra-app-key.pub")
    
  
}

#vpc & secuirity group

resource "aws_default_vpc" "default" {
  
}

resource aws_security_group my_security_group {
    name = "${var.env}-infra-app-sg"
    description = "this will add an tf generated security group"
    vpc_id = aws_default_vpc.default.id #interpolation (wayy to inherit the value from aws block)

    #inbound rules
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "SSH Open"
        
    }
    ingress {
        
        from_port = 80
        to_port = 80
        protocol ="tcp"
        cidr_blocks =  ["0.0.0.0/0"]
        description = "HTTP Open"
        
    }

    ingress {
        from_port = 8000
        to_port = 8000
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Flask app"
    }
    #outbound rules
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1" #simantically equivalent for all protocols
        cidr_blocks = ["0.0.0.0/0"]
        description = "all access open outbound"
    }
    tags = {
      Name ="${var.env}-infra-app-sg"
    }
}

#ec2_instance

resource "aws_instance" "myterrainstance" {
    count = var.instance_count
    # for_each = tomap({
    #     Aniket_ec2_from_tws_micro = "t3.micro"
    #     Aniket_ec2_from_tws_small = "t3.small"
    #     Aniket_ec2_from_tws_large = "t3.small"
    # })

    depends_on = [ aws_security_group.my_security_group,aws_key_pair.my_key ]
    key_name = "${var.env}-infra-app-key"
    security_groups = [aws_security_group.my_security_group.name]
    instance_type = var.instance_type
    #instance_type = each.value
    ami = var.instance_ami_id #ubuntu

    user_data = file("install_nginx.sh") #running shell script from C:\Users\Arijit\terraform-for-devops\install_nginx.sh
    user_data_replace_on_change = true
    
    root_block_device {
        volume_size = var.env== "prod" ? 20 : 10
        volume_type = "gp3"
    }
    
    
    tags = {
        #Name = "Anikets-instance-terra-aws"
        Name = "${var.env}-infra-app-instance"
        Environment = var.env
    }

    
}

resource "aws_instance" "my_imp_instance" {
    ami = "ami-0d559ec187243b245"
    instance_type = "t3.micro"
}