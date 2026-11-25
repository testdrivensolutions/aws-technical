terraform {
    backend "s3" {
        bucket       = "interview-testing"
        key          = "state/terraform.tfstate"
        region       = "eu-west-2"
        encrypt      = true
        use_lockfile = true
}