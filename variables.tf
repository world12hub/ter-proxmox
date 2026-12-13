variable "proxmox_endpoint" {
  description = "URL API вашего Proxmox"
  type        = string
}

variable "proxmox_api_token" {
  description = "API-токен формата user@realm!tokenid=secret"
  type        = string
  sensitive   = true # Terraform скроет значение этого поля в логах вывода plan/apply
}

variable "node_name" {
  description = "Имя узла в кластере Proxmox"
  type        = string
  default     = "pve"
}

variable "template_id" {
  description = "ID эталонного Cloud-Init шаблона"
  type        = number
  default     = 9000
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ для доступа к ВМ"
  type        = string
  sensitive   = true
}