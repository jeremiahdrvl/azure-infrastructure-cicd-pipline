# Infrastructure Security Scanning

## Overview

This project integrates Checkov into GitHub Actions
to perform automated security scanning of Terraform
infrastructure configurations.

## Security Scanning Workflow

Security scans execute during pull requests targeting
the main branch.

## Scanning Scope

The scanner evaluates Terraform configurations
across development, production, and reusable modules.

## Security Controls

- Infrastructure as Code scanning
- Automated policy evaluation
- Pull request security validation
- Security finding remediation

## Security Findings

Findings are reviewed to determine their relevance
and potential impact.

## Remediation Process

1. Identify the failed policy.
2. Review the affected Terraform resource.
3. Evaluate the security risk.
4. Implement appropriate remediation.
5. Rerun the security scan.
6. Review the resulting Terraform plan.

## Limitations

Static analysis does not guarantee that deployed
infrastructure is free from vulnerabilities.