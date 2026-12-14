# DevOps Bootcamp: Hands-on Labs

My hands-on work from the **Infratify DevOps Bootcamp 2026**. Over five weeks I went from Git basics to building, configuring and monitoring cloud infrastructure on AWS. Each folder is one lab. Every lab ran on a real AWS account and was merged into `main` through a pull request.

**Skills:** AWS · Terraform · Ansible · Docker · GitHub Actions · Prometheus · Grafana · Cloudflare · Linux · Git

---

## Highlight: Monitoring Stack ([`grafana1/`](grafana1))

An end-to-end lab that combines most of the bootcamp: Terraform builds the servers, Ansible configures them, and Prometheus and Grafana watch them.

```
                    ┌─────────────────────── AWS VPC (10.20.0.0/16) ───────────────────────┐
                    │                                                                       │
  Terraform ──────▶ │  node1                                     node2                      │
  (VPC, SG, EC2,    │  ├─ nginx                                  ├─ nginx                   │
   inventory.ini)   │  ├─ node_exporter :9100  ◀── scrape ──┐    └─ node_exporter :9100 ◀─┐ │
                    │  └─ Docker Compose                     │                            │ │
  Ansible ────────▶ │     ├─ Prometheus :9090 ───────────────┴────────────────────────────┘ │
  (disk, nginx,     │     └─ Grafana :3000 ──▶ "Armada Node Overview" dashboard             │
   exporter, stack) │                          └─▶ alert ──▶ Discord                        │
                    └───────────────────────────────────────────────────────────────────────┘
```

- **Terraform** creates the VPC, security group (ports 22, 80, 9090, 3000, 9100) and two EC2 instances. It also writes the Ansible `inventory.ini` from a template, so there is no copy-pasting of IP addresses.
- **Ansible** playbooks grow the root disk, install nginx with Jinja2 templates, install `node_exporter` on both nodes, and bring up the monitoring stack with Docker Compose.
- **Prometheus** scrapes both nodes every 15 seconds.
- **Grafana** shows CPU busy %, free disk space on `/` and network receive rate per node ([`dashboard.json`](grafana1/dashboard.json)), and sends an alert to Discord.

---

## Labs

| # | Lab | What I built | Tools |
|---|---|---|---|
| 1 | [AWS 1](aws1) | IAM user and AWS CLI setup | AWS IAM, AWS CLI |
| 2 | [AWS 2](aws2) | EC2 with an IAM role, accessed through SSM, plus S3 | EC2, IAM, SSM, S3 |
| 3 | [AWS 3](aws3) | VPC, subnets and route tables | VPC |
| 4 | [AWS 4](aws4) | Private networking with a NAT gateway and an Elastic IP, and pushing images to ECR | NAT Gateway, EIP, ECR |
| 5 | [Cloudflare 1](cloudflare1) | Custom domain DNS and a portfolio site on Cloudflare Pages | Cloudflare DNS, Pages |
| 6 | [Cloudflare 2](cloudflare2) | Proxying an EC2 origin and exposing a service with Cloudflare Tunnel | Cloudflare Proxy, Tunnel |
| 7 | [Docker 1](docker1) | Images and containers | Docker |
| 8 | [Docker 2](docker2) | Multi-stage Dockerfile (Node build stage → nginx runtime) with layer caching | Docker |
| 9 | [Docker 3](docker3) | Tagging and pushing to ECR, volumes and user-defined networks | Docker, ECR |
| 10 | [Docker 4](docker4) | A multi-container app with Redis, persistent volumes and `depends_on` | Docker Compose |
| 11 | [CI/CD 1–4](cicd4) | GitHub Pages deploys, a test gate with branch protection, secrets and variables, pushing images to GHCR, and auto-deploy to EC2 through a self-hosted runner | GitHub Actions, GHCR |
| 12 | [Terraform 1](terraform1) | VPC, subnet, internet gateway, routing and security group as code | Terraform |
| 13 | [Terraform 2](terraform2) | Public and private EC2 servers in separate subnets, using variables and outputs | Terraform |
| 14 | [Terraform 3](terraform3) | The same design refactored into reusable modules, with user data scripts | Terraform modules |
| 15 | [Terraform 4](terraform4) | Deploying the Rackula app on EC2 with an SSM IAM role and Docker in user data, written with help from an AI agent through the Terraform MCP server | Terraform, IAM, Docker |
| 16 | [Ansible 1](ansible1) | An nginx playbook run against a Terraform-generated inventory | Ansible, Terraform |
| 17 | [Ansible 2](ansible2) | Disk resize, variables, Jinja2 templates and handlers | Ansible |
| 18 | [Prometheus 1](prometheus1) | Prometheus scraping `node_exporter` on two nodes | Prometheus, Ansible |
| 19 | [Grafana 1](grafana1) | The full monitoring stack described above | Grafana, Prometheus, Docker Compose |

## Working Practices

- **Pull request per lab:** each lab was built on its own branch and merged through a PR (#3 to #21).
- **No secrets in Git:** `.tfstate` and `.tfvars` files are ignored. CI/CD secrets live in GitHub Secrets, and EC2 access uses SSM or local SSH keys that are never committed.

## Running a Terraform Lab

```bash
cd terraform2            # or any Terraform / Ansible lab
terraform init
terraform apply
# for Ansible labs, once Terraform has written inventory.ini:
ansible-playbook playbook-web.yaml
terraform destroy        # clean up when done
```

You need an AWS account, credentials set up with `aws configure`, and Terraform and Ansible installed.
