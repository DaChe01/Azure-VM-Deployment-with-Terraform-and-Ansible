#!/bin/bash

set -e

# Optional: log output to file
exec > >(tee terraform_run.log) 2>&1

# --- PRE-CHECK PHASE ---

echo "🔍 Checking prerequisites..."

for cmd in terraform az ansible-playbook ssh; do
  if ! command -v $cmd &> /dev/null; then
    echo "❌ Required command '$cmd' is not installed."
    exit 1
  fi
done

if ! az account show > /dev/null 2>&1; then
    echo "❌ Azure CLI not logged in. Please run 'az login'."
    exit 1
fi

echo "✅ Prerequisites OK."

# --- DEPLOYMENT PHASE ---

echo "🚀 Deploying infrastructure with Terraform..."
terraform init
terraform validate
terraform apply -auto-approve

# --- GET PUBLIC IP ---
echo "🌐 Fetching public IP..."
PUBLIC_IP=$(terraform output -raw public_ip_address)
echo "Public IP is: $PUBLIC_IP"

# --- ANSIBLE PHASE ---

echo "📦 Running Ansible playbook on the deployed VM..."

# Create temporary inventory file
cat <<EOF > inventory.ini
[azure_vm]
$PUBLIC_IP ansible_user=azureuser ansible_ssh_private_key_file=~/.ssh/id_rsa ansible_python_interpreter=/usr/bin/python3
EOF

# Run Ansible playbook
ansible-playbook -i inventory.ini playbook.yml

# --- WAITING PHASE ---
echo "⏳ Sleeping for 30 seconds before teardown..."
sleep 30

# --- DESTRUCTION PHASE ---

echo "🗑️ Destroying infrastructure..."
terraform destroy -auto-approve || {
    echo "⚠️ Terraform destroy failed. Deleting resource group directly..."
    az group delete --name "my-mumbai-rg" --yes --no-wait
}

echo "✅ All resources cleaned up. Done."
