include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "unit" {
  path   = "${dirname(find_in_parent_folders("root.hcl"))}/_units/repo.hcl"
  expose = true
}

inputs = {
  name        = "test-repo-burrito"
  description = "This is a test repository"
}
