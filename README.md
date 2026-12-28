# Terraform remote backend on S3

Stores Terraform state in S3 instead of on one laptop, with locking so two people cannot apply at once.

- `bootstrap/` creates the state bucket: versioned, encrypted and private.
- `example/` is a small project that keeps its state in that bucket.

Locking uses S3 itself (`use_lockfile`), which needs Terraform 1.10 or later. No DynamoDB table is required.

## Use it

Create the bucket once:

```bash
cd bootstrap
terraform init
terraform apply -var bucket_name=your-unique-bucket-name
```

Point the example at it:

```bash
cd ../example
cp backend.hcl.example backend.hcl    # then set your bucket name
terraform init -backend-config=backend.hcl
terraform apply
```

Check that the state is in S3:

```bash
aws s3 ls s3://your-unique-bucket-name/example/
```

## Clean up

Run `terraform destroy` in `example/`. The state bucket has `prevent_destroy` set, so remove that line first if you really want to delete it.
