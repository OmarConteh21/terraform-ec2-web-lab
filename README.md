# Terraform EC2 Web Server Lab

I built this lab to practice provisioning and updating AWS infrastructure
with Terraform. Terraform created an EC2 instance and a security group
that allows HTTP traffic on port 80. A startup script installed Apache
and wrote a simple HTML page when the instance first booted.

## Project files

- `main.tf` defines the AWS infrastructure and outputs the website URL.
- `user-data.sh` installs Apache, writes the HTML page, and starts the web server.

## Run the lab

Prerequisites: Terraform, AWS credentials with permission to deploy the lab,
and a default VPC with a public subnet in `us-east-1`.

```bash
terraform init
terraform plan
terraform apply
terraform output -raw website_url
```

Open the output URL once the startup script has finished.

## What I learned

- I used `terraform plan` to see that changing the EC2 `Name` tag would
  update the existing instance in place.
- When I edited the page heading in `user-data.sh`, the live page still
  showed the old heading. I learned that the script runs on first boot by
  default and Apache serves the HTML file the script already wrote, so the change I tried to make would be inactive
- I learned that applying a change to EC2 user data can restart the instance and change its public IP. When my old URL stopped responding, I checked the EC2 console and found that the instance had a different address.

## Cleanup

Run `terraform destroy` from the project folder to remove the lab resources.
I destroyed my lab resources after the exercise.