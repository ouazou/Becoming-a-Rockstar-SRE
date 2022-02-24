/**
 * Copyright 2018 Google LLC
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

variable "vpc_network_self_link" {}
variable "private_subnet_name" { description = " Subnet ip range"}
variable "subnet_suffix" { }
variable "vpc_name" {}
variable "region_name" {}
variable "zone" {}
variable "vm_tags" { type = list(string) }
variable "externalIp" { type  = bool }
variable "ssh_keys" {   type = string }
variable "osLoginMembers" {type =list(string)}
variable "enable-ssh-2fa" { type  = bool }
