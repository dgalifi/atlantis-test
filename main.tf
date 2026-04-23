# Use the local provider to avoid needing Cloud credentials
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

# This will create a file inside the Atlantis container's workspace
resource "local_file" "atlantis_test" {
  content  = "Atlantis is running locally!"
  filename = "${path.module}/atlantis_success.txt"
}

# An output so you can see the result in the API/logs
output "status" {
  value = "Success! Atlantis was here."
}
