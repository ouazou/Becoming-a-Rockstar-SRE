variable "var_project_id" {
         type = string
    }

variable "var_list_iam_binding" {
  type =list(object({
    role = string
    members = list(string)
  })
  )
}

variable "var_subnet_suffix_a" {
         type = string
    }
variable "var_subnet_suffix_b" {
         type = string
    }
variable "var_vpc_name" { 
         type = string
    }

variable "private_subnet_1" {
         type = string
    }
variable "private_subnet_2" {
         type = string
    }

variable "var_region" {
    type = string
}

variable "var_zone" {
  type = string
}

variable "var_vpn_gateway_external_ip" {
  type        = string
  description = "Public IP of the external VPN Gateway"
}

variable "var_peer_vpn_gateway_external_ip" {
  type        = string
  description = "Public IP of the external VPN Gateway"
}


variable "var_vpn_shared_secret" {
  description = "Tunnel shared secret"
  type        = string
  default = "swH1z0gbEURz2EK9x1ynU6CZdzxOpM46"
}

variable "var_vpn_destination_ip_range" {
  description = "Router Interface IP Range"
  type        = string
}

variable "var_vpn_target_tags" {
    type = list(string)
}
variable "var_ssh_keys" {
  type = list(object({
    publickey = string
    user = string
  }))
  description = "list of public ssh keys that have access to the VM"
  default = [
      {
        user = "sansareed.832206"
        publickey = "sansareed.pub"
      }
      ,
      {
              user = "theonfrey.636475"
              publickey = "theonfrey.pub"
      },
      {
              user = "jonfrey.601857"
              publickey = "jonfrey.pub"
      },
      {
              user = "petyrmormont.422614"
              publickey = "petyrmormont.pub"
      },
      {
              user = "daenerysbolton.360042"
              publickey = "daenerysbolton.pub"
      },
      {
              user = "rickonstone.911790"
              publickey = "rickonstone.pub"
      },
      {
              user = "catelynsand.630972"
              publickey = "catelynsand.pub"
      },
       {
              user = "zoubir.ouarab"
              publickey = "zouarab.pub"
      }
  ]
}
variable "var_osLoginMembers" { type = list(string)}

