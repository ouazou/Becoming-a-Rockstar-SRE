terraform {
  # Optional attributes and the defaults function are
  # both experimental, so we must opt in to the experiment.
  experiments = [module_variable_optional_attrs]
}

variable "vpc_name" {
  
}

variable "fwrules" {
  type = list(object({
    name          = string
    direction     = string
    allows        = optional(list(object({
        protocol  = string
        ports     = optional(list(string))
    })))
    
    denies   = optional(list(object({
        protocol  =string
        ports     = optional(list(string))
    })
    ))
    source_ranges           = optional(list(string))
    source_tags             = optional(list(string))
    source_service_accounts = optional(list(string))
    target_tags             = optional(list(string))
    target_service_accounts = optional(list(string))
    destination_ranges      = optional(list(string))
    priority = string
  }
  )
  )
}