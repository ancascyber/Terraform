# Terraform — AWS S3 Static Website (Import Project)

Terraform configuration for a live static website hosted on AWS S3, serving my project portfolio page.

**Live site:** http://acterraformprojectbucket.s3-website.us-east-2.amazonaws.com/

## What this project is

The bucket and website were originally built by hand. This project brings that existing, running infrastructure under Terraform management using config-driven import (`import` blocks, Terraform 1.5+) — the same task you face in a real environment where infrastructure predates IaC and can't be torn down and rebuilt.

The goal was a clean import: write configuration that matches the live resources exactly, so the first `terraform plan` shows no changes.

## What it manages

| Resource | Purpose |
|---|---|
| `aws_s3_bucket` | The bucket itself |
| `aws_s3_bucket_policy` | Public read access (`s3:GetObject`) via bucket policy |
| `aws_s3_bucket_website_configuration` | Static hosting — index and error documents |
| `aws_s3_bucket_public_access_block` | Public access settings required for a public site |

Written in the current AWS provider style: separate configuration resources rather than deprecated inline bucket arguments, and resource references (`aws_s3_bucket.current.id`) instead of repeated strings.

## Import process

1. Inspected the live bucket in the AWS console — bucket policy, static website hosting settings, and Block Public Access flags — and wrote each resource block to match reality.
2. Added one `import` block per resource, targeting the live bucket by name.
3. `terraform init`, then `terraform plan` — result: `4 to import, 0 to add, 0 to change, 0 to destroy`. A zero-change import plan confirms the configuration matches the live infrastructure.
4. `terraform apply` to adopt the resources into state.
5. Removed the import blocks and re-ran `terraform plan` — `No changes`, confirming the infrastructure is fully under management.

## Why the import path matters

Terraform treats the configuration as the source of truth. Any setting that exists on the live resource but is missing from the code will be *removed* on the next apply. Verifying a no-change plan before applying is the step that prevents an import from quietly modifying production.

## Usage

```bash
terraform init
terraform plan
terraform apply
```

Requires AWS credentials with S3 permissions. Region is set to `us-east-2` in the provider block.

## Notes

- `terraform.tfstate` is excluded via `.gitignore` — state files can contain sensitive resource details and don't belong in version control.
- `.terraform.lock.hcl` is committed to pin the provider version for reproducible builds.