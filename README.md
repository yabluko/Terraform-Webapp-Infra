## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 6.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.27.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_my_aws_instance"></a> [my\_aws\_instance](#module\_my\_aws\_instance) | ./modules/compute | n/a |
| <a name="module_my_vpc"></a> [my\_vpc](#module\_my\_vpc) | ./modules/vpc | n/a |

## Resources

| Name | Type |
|------|------|
| [aws_key_pair.ssh-key](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/key_pair) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_aws_public_key_path"></a> [aws\_public\_key\_path](#input\_aws\_public\_key\_path) | Path to the public SSH key | `string` | n/a | yes |
| <a name="input_aws_region"></a> [aws\_region](#input\_aws\_region) | AWS region | `string` | n/a | yes |
| <a name="input_host_cidr_ipv4"></a> [host\_cidr\_ipv4](#input\_host\_cidr\_ipv4) | IP cidr of my host | `string` | n/a | yes |
| <a name="input_public_key_name"></a> [public\_key\_name](#input\_public\_key\_name) | Public key name for ssh key | `string` | n/a | yes |

## Outputs

No outputs.
