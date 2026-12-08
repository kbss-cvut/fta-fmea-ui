variable "kc_admin_user" {
  description = "Keycloak username"
  type        = string
}

variable "kc_admin_password" {
  description = "Keycloak password"
  type        = string
  sensitive   = true
}

variable "kc_url" {
  description = "Keycloak server URL"
  type        = string
  default     = "http://localhost:8080"
}

variable "kc_realm" {
  description = "Keycloak realm name"
  type        = string
}

variable "kc_access_token_lifespan" {
  description = "Access token lifespan"
  type        = string
  default     = "5m"
}
variable "db_server_auth_client_secret" {
  description = "Client secret of the db-server Keycloak client used by db-server-auth proxy"
  type        = string
  sensitive   = true
}

variable "db_server_auth_redirect_url" {
  description = "Public OAuth2 callback URL of db-server-auth proxy"
  type        = string
}

variable "db_server_auth_sign_out_url" {
  description = "Public sign out URL of db-server-auth proxy, called by Keycloak front-channel logout"
  type        = string
}