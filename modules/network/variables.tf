variable "name_prefix" {
  description = "Prefiks alle ressursnavn i modulen bygges fra, f.eks. iac7f2-iac-dev."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.name_prefix))
    error_message = "name_prefix kan bare inneholde små bokstaver, tall og bindestrek (3-20 tegn)."
  }
}

variable "location" {
  description = "Azure-region ressursene opprettes i. Settes av den som kaller modulen."
  type        = string
}

variable "resource_group_name" {
  description = "Navnet på en eksisterende ressursgruppe. Modulen oppretter den ikke selv."
  type        = string
}

variable "address_space" {
  description = "Adresserommet til det virtuelle nettverket (CIDR)."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_address_prefix" {
  description = "Adresseområdet til subnettet. Må ligge innenfor address_space."
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "data_subnet_address_prefix" {
  description = "Adresseområdet til data-subnettet. Må ligge innenfor address_space og ikke overlappe subnettet over."
  type        = list(string)
  default     = ["10.0.2.0/24"]
}

variable "ssh_source_prefix" {
  description = "Hvor SSH (port 22) er tillatt fra. Aldri hele internett."
  type        = string
  default     = "VirtualNetwork" # Azure service tag: bare trafikk fra eget VNet
}

variable "tags" {
  description = "Tagger som settes på ressursene modulen oppretter."
  type        = map(string)
  default     = {}
}
