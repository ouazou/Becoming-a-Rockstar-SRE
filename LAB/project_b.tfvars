var_project_id="org-b-339200"
var_region="us-central1"
var_zone="us-central1-a"
var_vpc_name="b"
var_subnet_suffix_a="a"
var_subnet_suffix_b="b"
private_subnet_1="10.1.10.0/24"
private_subnet_2="10.1.20.0/24"
var_osLoginMembers = ["user:zoubir.ouarab@gmail.com"]
var_vpn_shared_secret="swH1z0gbEURz2EK9x1ynU6CZdzxOpM46"
var_vpn_gateway_external_ip="35.222.126.81"
var_peer_vpn_gateway_external_ip="34.133.96.227"
var_vpn_destination_ip_range="10.0.10.0/24"
var_vpn_target_tags=["ba"]
var_list_iam_binding=[
    {
        role="roles/compute.admin"
        members=["user:rickonstone.911790@gmail.com","user:catelynsand.630972@gmail.com"]
    },

    {
        role="roles/compute.instanceAdmin.v1"
        members=["user:petyrmormont.422614@gmail.com","user:daenerysbolton.360042@gmail.com"]
    },
    {
        role="roles/compute.networkAdmin"
        members=["user:theonfrey.636475@gmail.com","user:jonfrey.601857@gmail.com",]
    },
    {
        role="roles/iam.securityAdmin"
        members=["user:sansareed.832206@gmail.com"]
    }
]


