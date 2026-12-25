provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project     = "sound-vault"
      Environment = "dev"
      ManagedBy   = "terraform"
    }
  }
}
