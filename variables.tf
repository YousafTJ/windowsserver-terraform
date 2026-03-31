variable "admin_password" {
  description = "Password til Windows Server"
  type        = string
  sensitive   = true
}


variable "my_ip" {
  description = "Din hjemme IP til RDP/SSH adgang"
  type        = string
  default     = "62.198.69.3/32"
}

variable "praktik_ip" {
  description = "Praktik plads IP"
  type        = string
  default     = "109.70.51.150/32"
}