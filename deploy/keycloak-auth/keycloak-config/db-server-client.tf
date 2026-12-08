# Confidential OIDC client used by db-server-auth (oauth2-proxy) to authenticate users accessing db-server from outside
resource "keycloak_openid_client" "db_server" {
  realm_id  = keycloak_realm.realm.id
  client_id = "db-server"
  name      = "db-server"
  enabled   = true

  access_type                  = "CONFIDENTIAL"
  client_secret                = var.db_server_auth_client_secret
  standard_flow_enabled        = true
  direct_access_grants_enabled = false

  valid_redirect_uris = [var.db_server_auth_redirect_url]

  # On Keycloak logout (e.g. from fta-fmea) the browser also calls db-server-auth sign out, removing its session cookie
  frontchannel_logout_enabled = true
  frontchannel_logout_url     = var.db_server_auth_sign_out_url
}
