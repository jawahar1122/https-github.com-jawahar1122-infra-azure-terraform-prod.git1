

variable "rg_name" {
  description = "The name of the resource group"
 

  default     = ["TXT-ResourceGroup",
                 "TXT-ResourceGroup2",
                 "TXT-ResourceGroup3", "TXT-ResourceGroup4",]
  }

variable "location" {
  description = "The Azure region where the resource group will be created"
 
  default     = [
    "West Europe",
    "East US",
    "Central US",
    "Central India",
  ]
}



resource "azurerm_resource_group" "TXT" {
 for_each = toset(var.rg_name)
  name     = each.value
  location = var.location[index(var.rg_name, each.value)]

}