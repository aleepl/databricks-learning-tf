ENVIRONMENT ?= dev

.PHONY: cred rg st blob init initonly console fmt valid refresh statelist stateshow plan apply destroy
all: init plan apply

install-tf:
	sudo apt-get update && sudo apt-get install -y gnupg software-properties-common &&\
	wget -O- https://apt.releases.hashicorp.com/gpg | \
	gpg --dearmor | \
	sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null &&\
	gpg --no-default-keyring \
	--keyring /usr/share/keyrings/hashicorp-archive-keyring.gpg \
	--fingerprint &&\
	echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list &&\
	sudo apt update
	sudo apt-get install terraform

install-aws-cli:
	sudo apt-get update && sudo apt-get install -y unzip && \
	curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" && \
	unzip awscliv2.zip && \
	sudo ./aws/install

init: 
	terraform init

console:
	terraform console

fmt:
	terraform fmt

validate:
	terraform validate

refresh:
	terraform refresh

statelist:
	terraform state list

plan: fmt validate
	terraform plan -out ./plan -var-file="env.${ENVIRONMENT}.tfvars" && terraform show -json plan > plan.json

apply:
	terraform apply -auto-approve

destroy:
	terraform destroy -var-file="env.${ENVIRONMENT}.tfvars"

tfdoc: fmt validate
	terraform-docs markdown table --output-file README.md --output-mode inject ./
