# legacy-infra

Synthetic, built to exercise [Krino](https://krinosec.com). Nothing here is real, and the
Terraform is never applied.

Terraform with misconfigurations left in on purpose, a public bucket and SSH open to the internet,
for when Krino reads IaC findings. Its workflow checks the formatting and keeps a `lint-report`
artefact, but no scan.

What it exercises:

- runs with artefacts, none of them a scan, which Krino records as having no matching artefact
