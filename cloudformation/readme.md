# CloudFormation

This project has two parts: first, it creates the base scenario, including the VPCs and their resources. Then, a second stack of Cloud Formation creates the private links. This separation allows you to observe the state both before and after the changes.

## Part One - basescenario 

This will create the infrastructure for the two VPCs, with their resources in isolated private networks that have no communication with each other.

1. Manually create an S3 bucket 

2. Upload the Cloud Formation **basescenario** scripts in the S3 bucket previously configured.

3. Create an RDS password-type SecureString parameter in AWS Systems Manager - Parameter Store, and save the DB password.

4. Enter into CloudFormation and upload and run the file **basescenario** main.yaml from your s3 bucket previously configured.

5. Verify that everything was created successfully. Should have two VPCs with their respective private subnets, two EC2 instances—one in each VPC—an RDS server with a 'customer' database, and an S3 bucket.

EC2-A receives an instance role that can list, read, upload, and delete objects only in the `AppBucket` created by the stack.

```
An AMI with a pre-installed HTTP server is used, containing a "welcome ok" HTML page and an HTML health check page.
```

## Part Two - privatelink

Private Links for each resource, including the gateway endpoint for S3, will now be created.

1. Upload the CloudFormation **privatelink** scripts in the S3 bucket previously configured.

2. Enter into CloudFormation and upload the files **privatelink** yaml from your s3 bucket previously configured.

3. The scripts are organized into stacks for the customer and the provider, and further categorized by connection type: interface, resource, and gateway endpoint.

4. The provider stacks must be executed first, followed by the client stacks. It is possible to execute them independently to test the various components.

5. To connect an EC2 instance to another EC2 instance in a second VPC, you can use either of two connection methods: via an NLB (Network Load Balancer) using an "Interface" stack, or by connecting the EC2 instances directly to one another using an "EC2 resource" stack.

6. Verify that everything was created successfully, The interface, resource, and gateway endpoints should be created.

7. Follow the steps provided in the test files. The file testSteps.md describes the tests you can perform.

## Files and execution order 

| stack |exec order | VPC |
|-------|-----------|-----|
|interface-provider|1|Provider|
|interface-customer|2|Customer|
|resource-provider-ec2|1*|Provider|
|resource-customer-ec2|2*|Customer|
|resource-provider-rds|3|Provider|
|resource-customer-rds|4|Customer|
|gayeway-s3|5|Customer|


```text
To connect to the EC2 instance in VPC A (Customer) and perform tests, you must add port 22 to the security group (SG) and create an Instance Connect endpoint.

Before deleting the stack, remember to delete the Instance Connect endpoint; otherwise, you will not be able to delete the stack.
```