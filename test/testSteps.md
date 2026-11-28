# Test Interface Endpoint

## Prerequisites
First, execute the following on an EC2 instance in VPC B:
```bash
sudo systemctl daemon-reload
sudo systemctl enable healthcheck
sudo systemctl start healthcheck
```

This does three things:
1. daemon-reload: updates the systemd configuration.
2. enable: configures automatic startup when Linux boots.
3. start: starts the service now.

## Step 1. Connect to the customer instance to perform tests (EC2 in VPC A)

Connect to the EC2 instance in VPC A (Customer) using Instance Connect and execute the following commands to perform validations.

```text
To connect to the EC2 instance in VPC A (Customer) and perform tests, you must add port 22 to the security group (SG) and create an Instance Connect endpoint.

Before deleting the stack, remember to delete the Instance Connect endpoint; otherwise, you will not be able to delete the stack.
```

## Step 2: Test the connection via the interface endpoint.

By executing the following commands, you can verify whether you can reach the instances in VPC B via the interface endpoint.

```bash
curl -i http://<DNS names regional>/
```

You should receive a response like this, including the web server's IP address. Since there are two EC2 instances, the NLB will distribute traffic between them, and you should see different IP addresses.

```
Welcome OK from ip-10-20-1-xxx.us-east-2.compute.internal - 10.20.1.xxx 
```
To check the /health endpoint

```bash
curl -i http://<DNS names regional>/health
```

should response 

```
OK
```
This confirms that the connection is **successful**.

## Step 3. Test the connection via the resource endpoint to EC2.

Due to limitations with the Amazon trial account I am using, I was unable to deploy the resource endpoints (using VPC Lattice), as an SPC policy restricts my account's role. The documentation and testing remain pending.
```
:(
```
## Step 4. Test the connection via the resource endpoint to RDS.

Due to limitations with the Amazon trial account I am using, I was unable to deploy the resource endpoints (using VPC Lattice), as an SPC policy restricts my account's role. The documentation and testing remain pending.
```
:(
```

## Step 5. Test the connection via the gateway endpoint to S3.

from EC2-A:
```bash
aws s3 ls
```
test the bucket, add test.txt file in the bucket:
```bash
echo "test" > test.txt
aws s3 cp test.txt s3://privatelink-basescenario-appbucket-vh5iwj9uu4w8/test.txt
```
You need the IAM role for EC2-A to have the appropriate permissions, for example, s3:ListBucket. that was add in basescenario template

You can also check the paths:
```bash
aws ec2 describe-route-tables \
  --route-table-ids rtb-xxxxxxxx \
  --query 'RouteTables[].Routes'
```
