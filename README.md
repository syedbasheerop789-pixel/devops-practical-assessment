# devops-practical-assessment

\# DevOps Practical Assessment



\## Project Overview



This project demonstrates an end-to-end DevOps workflow using CI/CD automation, containerization, security scanning, and Infrastructure as Code.



\## Architecture



Developer

&#x20;   |

&#x20;   v

GitHub Repository

&#x20;   |

&#x20;   v

Jenkins CI/CD Pipeline

&#x20;   |

&#x20;   +--> Docker Build

&#x20;   |

&#x20;   +--> Trivy Security Scan

&#x20;   |

&#x20;   v

Terraform

&#x20;   |

&#x20;   v

AWS EC2 Deployment





\## Tools Used



\- Git \& GitHub

\- Jenkins

\- Docker

\- Trivy

\- Terraform

\- AWS EC2





\## CI/CD Pipeline Flow



1\. Developer pushes code to GitHub

2\. Jenkins pulls source code

3\. Docker image is built

4\. Trivy scans image vulnerabilities

5\. Terraform provisions AWS infrastructure





\## Terraform Infrastructure



Resources created:



\- AWS EC2 Instance

\- Security Group

\- Subnet Configuration





Terraform commands used:



```bash

terraform init

terraform fmt

terraform validate

terraform plan

terraform apply

