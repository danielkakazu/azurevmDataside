#!/bin/bash
set -e

terraform_docs_version=v0.16.0
terraform_tflint_version=v0.33.1
terraform_tfsec_version=v0.60.1

#sudo apt install python3-pip unzip &> /dev/null

pip install -q pre-commit
curl -sLo ./terraform-docs.tar.gz https://github.com/terraform-docs/terraform-docs/releases/download/${terraform_docs_version}/terraform-docs-${terraform_docs_version}-Linux-amd64.tar.gz && tar -xzf terraform-docs.tar.gz terraform-docs && rm terraform-docs.tar.gz && chmod +x terraform-docs && sudo mv terraform-docs /usr/bin/
curl -sLo ./terraform-tflint.zip https://github.com/terraform-linters/tflint/releases/download/${terraform_tflint_version}/tflint_linux_amd64.zip && unzip -qq terraform-tflint.zip && rm terraform-tflint.zip && chmod +x tflint && sudo mv tflint /usr/bin/
curl -sLo ./tfsec https://github.com/tfsec/tfsec/releases/download/${terraform_tfsec_version}/tfsec-linux-amd64 && chmod +x tfsec && sudo mv tfsec /usr/bin/
