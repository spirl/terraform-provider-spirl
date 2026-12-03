# Grant Trust Domain Admin on a trust domain to a user
resource "spirl_role_grant" "td_admin" {
  scope_type = "trust_domain"
  scope_id   = spirl_trust_domain.my_domain.id
  role_id    = "tdr------admin"
  user_email = "admin@example.com"
}

# Grant Trust Domain Auditor on a trust domain to a service account
resource "spirl_role_grant" "td_auditor" {
  scope_type           = "trust_domain"
  scope_id             = spirl_trust_domain.my_domain.id
  role_id              = "tdr----auditor"
  service_account_name = "compliance-reporter"
}

# Grant Administrator on a realm to an IdP group; members of the group inherit
# the role at login based on the groups on their session
resource "spirl_role_grant" "realm_admin" {
  scope_type = "realm"
  scope_id   = spirl_realm.production.id
  role_id    = "rr------admin"
  idp_group  = "platform-team"
}
