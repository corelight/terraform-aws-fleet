# ⚠️ DEPRECATED — This repository has moved

> **This repository is no longer maintained and has been archived (read-only).**
> All Corelight Terraform modules now live in the
> **[Corelight Terraform monorepo](https://github.com/corelight/terraform)**.

**New location:** [`modules/aws/fleet`](https://github.com/corelight/terraform/tree/main/modules/aws/fleet)

**Update your module `source`** (replace `<version>` with a [release tag](https://github.com/corelight/terraform/releases), e.g. `v29.0.5-5`):

```terraform
module "fleet" {
  source = "github.com/corelight/terraform//modules/aws/fleet?ref=<version>"
}
```

See the [monorepo README](https://github.com/corelight/terraform#readme) for the full module list.

---

# terraform-aws-fleet

Terraform for Corelight's AWS Fleet Deployment.

## Usage

```terraform


module "fleet" {
  source = "github.com/corelight/terraform-aws-fleet"

  vpc_id                = "<vpc id>"
  public_subnets        = ["<public subnet id 1>", "<public subnet id 2>"]
  private_subnet        = "<private subnet id>"
  route53_zone_name     = "<your-domain.com>"
  subdomain             = "fleet"
  certificate_arn       = "<acm certificate arn>"
  aws_key_pair_name     = "<key pair name>"
  fleet_username        = "<fleet admin username>"
  fleet_password        = "<fleet admin password>"
  community_string      = "<community string for sensor pairing>"
  fleet_certificate_file_path = "<path to fleet certificate file>"
  fleet_sensor_license_file_path = "<path to sensor license file>"

  # Optional variables
  aws_ec2_size          = "t3.large"
  fleet_version         = "28.2.2"
  radius_enable         = false
  radius_address        = ""
  radius_shared_secret  = ""
}

### Deployment
The variables for this module all have default values that can be overwritten
to meet your naming and compliance standards.

## License

The project is licensed under the [MIT][] license.

[MIT]: LICENSE
