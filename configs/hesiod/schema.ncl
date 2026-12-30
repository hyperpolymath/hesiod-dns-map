# SPDX-License-Identifier: MPL-2.0
# Hesiod DNS configuration schema - Nickel type contracts

let ServiceEntryContract = {
  name | String,
  host | String,
  port | Number,
  protocol | String | default = "tcp",
}
in

let UserEntryContract = {
  username | String,
  uid | Number,
  gid | Number,
  gecos | String | default = "",
  home | String,
  shell | String | default = "/bin/bash",
}
in

let GroupEntryContract = {
  name | String,
  gid | Number,
  members | Array String | default = [],
}
in

let HesiodConfigContract = {
  domain | String,
  lhs | String,
  rhs | String,
  ttl | Number | default = 300,
  dns_port | Number | default = 53,
  http_port | Number | default = 8080,
  services | Array ServiceEntryContract | default = [],
  users | Array UserEntryContract | default = [],
  groups | Array GroupEntryContract | default = [],
}
in

{
  ServiceEntry = ServiceEntryContract,
  UserEntry = UserEntryContract,
  GroupEntry = GroupEntryContract,
  HesiodConfig = HesiodConfigContract,
}
