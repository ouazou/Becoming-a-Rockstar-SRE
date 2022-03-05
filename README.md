# 1. Lab & Projects setup
## 1.1. Connect to you gcp account
Run `gcloud init`, or run `gcloud auth login` if the config is already setup
 
## 1.2. Create projects
Run: 
- `gcloud reate org-admin`\
- `gcloud reate org-a` \
- `gc\loud create org-b`\
then run `gcloud projects list` to get the project ids

| PROJECT_ID | NAME|  PROJECT_NUMBER|
|------------|-----|----------------|
| org-a-339200| ORG-A | 47893986906 |
| org-admin-342023 | ORG-ADMIN | 457678299572 |
| org-b-339200 | ORG-B | 487012358097 |

## 1.3. Create a sysadmin service account in org-admin project  and set it as project owner for org-a & org_b projects
Run:
1. `gcloud config set project org-admin-342023`\
1. `gcloud iam service-accounts create terraform-sa --display-name="Terra_Service"`\
1. `gcloud projects add-iam-policy-binding org-a-339200 --member="serviceAccount:terraform-sa@org-admin-342023.iam.gserviceaccount.com" --role="roles/owner"`\
1. `gcloud projects add-iam-policy-binding org-b-339200 --member="serviceAccount:terraform-sa@org-admin-342023.iam.gserviceaccount.com" --role="roles/owner"`
        
# 2. Deploy the infrastructure using Terraform         
## 2.1. Reserve the Static IP for the VPN tunnel

Change folder to ./STATIC_IP  then run:
1. `terraform init` the first time or each time a new module is added
1. `terraform workspace select org_a`
1. `terraform apply --var-file="project_a.tfvars" -auto-approve`\
from the ouput  vpn-static-external-ip as vpn external IP( **IP-1** )  for VPC A 
1. `terraform workspace select org_b`
1. `terraform apply --var-file="project_b.tfvars" -auto-approve`\
from the ouput cp vpn-static-external-ip as vpn external IP(**IP-2**)  for VPC B

## 2.2. Create the infrastructure    
Change folder to ./LAB then run:

1. Generate  rsa public key  and copy them to LAB\sshkeys  for:
      - sansareed.832206@gmail.com
      - theonfrey.636475@gmail.com
      - jonfrey.601857@gmail.com
      - petyrmormont.422614@gmail.com
      - daenerysbolton.360042@gmail.com
      - rickonstone.911790@gmail.com
      - catelynsand.630972@gmail.com
      
1. in *LAB\variable.tf* file update variable `var_ssh_keys` with the public key files names.
1. Assign in project_a.tfvars
  vpn-static-external-ip for VPC A to var_vpn_gateway_external_ip       ="**IP-1**"\
  vpn-static-external-ip for VPC B to var_peer_vpn_gateway_external_ip  ="**IP-2**"
1. Assign in project_b.tfvars
  vpn-static-external-ip for VPC B to var_vpn_gateway_external_ip       ="**IP-2**"\
  vpn-static-external-ip for VPC A to var_peer_vpn_gateway_external_ip  ="**IP-1**"
1. run `terraform init` the first time or each time a new module is added 
1. run `terraform workspace select org_a`
1. run `terraform apply --var-file="project_a.tfvars" -auto-approve`\
	From  the output webserver_external_ip copy the Ip address as ab1_webserver_external_ip
1. run `terraform workspace select org_b`
1. run `terraform apply --var-file="project_b.tfvars" -auto-approve`\
	From the output webserver_external_ip  copy the Ip address as bb1_webserver_external_ip

## 2.3. Apply firewal rules
Change folder to ./FW_RULES then run:

in *FW_RULES\firewall-rules\rules_b\rule_b_8.json* and *FW_RULES\firewall-rules\rules_b\rule_b_7.json*  
  set destination_ranges to ab1_webserver_external_ip/32 

in *FW_RULES\firewall-rules\rules_a\rule_a_6.json*  
   set destination_ranges to bb1_webserver_external_ip/32 then run:
1. `terraform init` the first time or each time a new module is added
1. `terraform workspace select org_a`
1. `terraform apply --var-file="project_a.tfvars" -auto-approve`
1. `terraform workspace select org_b`
1. `terraform apply --var-file="project_b.tfvars" -auto-approve`

# 3. undeploy the infratstructure
in the root folder  run :\
- ./destroy  (windows)/
- ./destroy.sh (linux)