# Azure VM Deployment with Terraform and Ansible

This project showcases how to provision virtual machines on **Microsoft Azure** using **Terraform** and then automatically set up an **NGINX web server** on those machines with **Ansible**.

---

## Project Overview

* **Terraform** is used to define and create Azure infrastructure.
* **Ansible** configures the provisioned VMs and installs NGINX.
* A **shell script** ties everything together for deployment, testing, and cleanup.

---

## Key Tasks Completed

* Developed Terraform configuration files to provision multiple Azure virtual machines.
* Created Ansible playbooks to install and configure the NGINX web server.
* Wrote a shell script to handle the complete workflow:

  * Provision infrastructure using Terraform
  * Configure servers using Ansible
  * Tear down the resources after validation

---

## Requirements

Before running this project, ensure you have:

* An active Azure subscription
* Terraform installed locally
* Ansible installed locally
* Azure CLI set up and authenticated
* A Bash shell environment

---

## Usage Instructions

### Step 1: Execute the deployment script

Run the provided shell script to automatically provision and configure the infrastructure:

```bash
./deploy-and-test.sh
```
