terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.17.0, < 7.0.0"
    }
  }
}

provider "aws" {
  region              = var.region
  allowed_account_ids = [var.account_id]

  default_tags {
    tags = {
      ssc_cbrid = "22DI"
    }
  }
}

provider "aws" {
  alias               = "core_services"
  region              = var.region
  allowed_account_ids = [var.account_id]

  default_tags {
    tags = {
      ssc_cbrid = "22DH"
    }
  }
}

provider "aws" {
  alias               = "us-east-1"
  region              = "us-east-1"
  allowed_account_ids = [var.account_id]

  default_tags {
    tags = {
      ssc_cbrid = "22DI"
    }
  }
}

provider "aws" {
  alias               = "core_services_us_east_1"
  region              = "us-east-1"
  allowed_account_ids = [var.account_id]

  default_tags {
    tags = {
      ssc_cbrid = "22DH"
    }
  }
}