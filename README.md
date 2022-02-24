# 1. Lab & Projects setup
## 1.1. Connect to you gcp account
run `gcloud init`, or run `gcloud auth login` if the config is already setup
 
## 1.2. Create projects
run `gcloud reate or\g-admin`\
`gcloud reate org-a` \
`gc\loud create org-b`\
then run `gcloud projects list` to get the project ids

| PROJECT_ID | NAME|  PROJECT_NUMBER|
|------------|-----|----------------|
| org-a-339200| ORG-A | 47893986906 |
| org-admin-342023 | ORG-ADMIN | 457678299572 |
| org-b-339200 | ORG-B | 487012358097 |

## 1.3. Create a sysadmin service account in org-admin project  and set it as project owner for org-a & org_b projects

- run `gcloud config set project org-admin-342023`\
- run `gcloud iam service-accounts create terraform-sa --display-name="Terra_Service"`\
- run `gcloud projects add-iam-policy-binding org-a-339200 --member="serviceAccount:terraform-sa@org-admin-342023.iam.gserviceaccount.com" --role="roles/owner"`\
- run `gcloud projects add-iam-policy-binding org-b-339200 --member="serviceAccount:terraform-sa@org-admin-342023.iam.gserviceaccount.com" --role="roles/owner"`
        
# 2. DEploy the infrastructure using Terraform         
## 2.1. Reserve the Static IP for the VPN tunnel

CD ./STATIC_IP
- run `terraform workspace select org_a`
- run `terraform apply --var-file="project_a.tfvars" -auto-approve`\
from the ouput  vpn-static-external-ip as vpn external IP( **IP-1** )  for VPC A 
- run `terraform workspace select org_b`
- run `terraform apply --var-file="project_b.tfvars" -auto-approve`\
from the ouput cp vpn-static-external-ip as vpn external IP(**IP-2**)  for VPC B

## 2.2. Create the infrastructure    
CD ../LAB

1. Assign in project_a.tfvars
  vpn-static-external-ip fro VPC A to var_vpn_gateway_external_ip       ="**IP-1**"\
  vpn-static-external-ip fro VPC B to var_peer_vpn_gateway_external_ip  ="**IP-2**"\
2. Assign in project_b.tfvars
  vpn-static-external-ip fro VPC B to var_vpn_gateway_external_ip       ="**IP-2**"\
  vpn-static-external-ip fro VPC A to var_peer_vpn_gateway_external_ip  ="**IP-1**"\
  
3. run `terraform workspace select org_a`
4. run `terraform apply --var-file="project_a.tfvars" -auto-approve`\
	cp webserver_external_ip = "ab1 :34.72.54.78"

5. run `terraform workspace select org_b`
6. run `terraform apply --var-file="project_b.tfvars" -auto-approve`\
	cp webserver_external_ip = "bb1 :34.122.155.23"

## 2.3. Apply firewal rules
cd ../FW_RULES\
in firewall-rules\rules_b\rule_b_8.json  
  set destination_ranges to ab1_webserver_external_ip/32 like  = "ab1 :34.66.227.107/32"
- run `terraform workspace select org_a`
- run `terraform apply --var-file="project_a.tfvars" -auto-approve`
- run `terraform workspace select org_b`
- run `terraform apply --var-file="project_b.tfvars" -auto-approve`

# 3. undeploy the infratsucture
in the root folder  run :\
./destroy
