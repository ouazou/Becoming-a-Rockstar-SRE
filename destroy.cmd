cd FW_RULES
terraform workspace select org_a
terraform destroy --var-file="project_a.tfvars" -auto-approve
terraform workspace select org_b
terraform destroy --var-file="project_b.tfvars" -auto-approve
cd ../LAB
terraform workspace select org_a
terraform destroy --var-file="project_a.tfvars" -auto-approve
terraform workspace select org_b
terraform destroy --var-file="project_b.tfvars" -auto-approve
cd ../STATIC_IP
terraform workspace select org_a
terraform destroy --var-file="project_a.tfvars"  -auto-approve
terraform workspace select org_b
terraform destroy --var-file="project_b.tfvars"  -auto-approve
cd ..
