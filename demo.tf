provider "aws" {
  region     = "us-east-2"
}

provider "aws" {
  region     = "us-east-1"
  alias      = "us-east1"
}

resource "aws_instance" "us-east2" {
  ami           = "ami-0ca4d5db4872d0c28"
  instance_type = "t3.micro"
}

resource "aws_instance" "us-east1" {
  ami           = "ami-08982f1c5bf93d976"
  instance_type = "t3.micro"
  provider      = aws.us-east1
}

resource "aws_s3_bucket" "myfirstbucket" {
  bucket = "mysecound-tf-firsttest-bucket"

  tags = {
    Name        = "My tf bucket"
    Environment = "Dev-Env"
  }
}

resource "aws_s3_bucket_versioning" "versioning_myfirstbucket" {
  bucket = aws_s3_bucket.myfirstbucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_vpc" "dev" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "dev.vpc"
  }
}

resource "aws_subnet" "sub" {
  vpc_id     = aws_vpc.dev.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "dev.subnet"
  }
}

resource "aws_db_instance" "projectdb" {
  allocated_storage    = 10
  db_name              = "myterraformdb"
  engine               = "mysql"
  engine_version       = "8.4"
  instance_class       = "db.t3.micro"
  username             = "foo"
  password             = "foobarbaz"
  parameter_group_name = "default.mysql8.4"
  skip_final_snapshot  = true
}