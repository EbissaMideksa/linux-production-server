#!/usr/bin/env bats

@test "UFW should be active" {
  run sudo ufw status
  [[ "$output" == *"Status: active"* ]]
}

@test "SSH port should be allowed" {
  run sudo ufw status
  [[ "$output" == *"22"* ]]
}