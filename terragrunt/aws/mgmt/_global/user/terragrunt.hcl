include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

include "component" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_units/user.hcl"
}

dependencies {
  paths = ["../account_password_policy"]
}

inputs = {
  role_name_roleswitch_admin = include.root.locals.merged_vars.name_admin_role
}
