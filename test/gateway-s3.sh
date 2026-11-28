aws s3 ls s3://<bucketname>

curl -I https://<bucketname>.s3.us-east-2.amazonaws.com

echo "test" > test.txt
aws s3 cp test.txt s3://<bucketname>/test.txt