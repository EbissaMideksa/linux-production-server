#!/usr/bin/env bats

@test "curl should be installed" {
  run which curl
  [ "$status" -eq 0 ]
}

@test "git should be installed" {
  run which git
  [ "$status" -eq 0 ]
}

@test "ufw should be installed" {
  run which ufw
  [ "$status" -eq 0 ]
}