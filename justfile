update-inputs:
  tack update

switch-pavilion:
  nh os switch -H pavilion

switch-precision:
  nh os switch -H precision --build-host precision --target-host precision

update-pavilion: update-inputs switch-pavilion

update-precision: update-inputs switch-precision

switch-infra: switch-pavilion switch-precision

update-infra: update-inputs switch-pavilion switch-precision
