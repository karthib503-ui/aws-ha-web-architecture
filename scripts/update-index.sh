#!/bin/bash
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
AZ=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/placement/availability-zone)
PRIVATE_IP=$(hostname -I | awk '{print $1}')

sed -e "s|__INSTANCE_ID__|$INSTANCE_ID|g" \
    -e "s|__AZ__|$AZ|g" \
    -e "s|__PRIVATE_IP__|$PRIVATE_IP|g" \
    /var/www/html/index.template.html > /var/www/html/index.html