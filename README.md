# Create an VPC and EC2 Instance on AWS using Terraform
## Steps
1. Define Environment Variables
   ```bash
   export AWS_ACCESS_KEY_ID="YOUR_ACCESS_KEY"
   export AWS_SECRET_KEY_ID="YOUR_SECRET_KEY"
   export AWS_DEFAULT_REGION=""
   #(optional) export AWS_SESSION_TOKEN=""
   ```

2. **(Optional)** Configure S3 as the Backend if you want in provider.tf
3. Init/Download the AWS Terraform Provider
   ```bash
   terraform init
   ```
4. Generate an SSH-Key Pair, so you can enter the EC2 Instance Later
   ```bash
   ssh-keygen -f ./my-ssh-key
   ```
5. Create the Resources
   ```bash
   terraform apply
   ```

## Result
- You should be able to SSH to the EC2 Instance
  ```bash
  # Get the EC2 Public IP Address
  terraform output --raw ec2_public_ip 
  # SSH using private-key to the EC2
  ssh -i my-ssh-key ubuntu@YOUR_EC2_PUBLIC_IP
  ```
- NGINX Web Server is Running and Publicly Accessible in :
  ```
  http://YOUR_EC2_PUBLIC_IP
  ```