# High-Availability Web Architecture on AWS (VPC, ALB, Auto Scaling)

A fault-tolerant, multi-AZ web architecture built on AWS using custom VPC network segmentation, an internet-facing Application Load Balancer (ALB), an Auto Scaling Group (ASG) across isolated private subnets, and a custom Apache2 AMI serving a live portfolio application.

## Architecture Overview

```text
Internet Users ─► Application Load Balancer (Public Subnets: 1a & 1b)
                        │
                        ▼ (HTTP 80 restricted to ALB Security Group)
                  Auto Scaling Group (Min: 2, Desired: 2, Max: 4)
                  ├── EC2 Apache Server (Private Subnet 1a)
                  └── EC2 Apache Server (Private Subnet 1b)