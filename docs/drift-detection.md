# Terraform Infrastructure Drift Detection

## Overview

This project implements automated infrastructure drift
detection using Terraform and GitHub Actions.

## Objective

Detect changes made to Azure infrastructure outside
the Terraform deployment pipeline.

## Implementation

The workflow uses Terraform refresh-only planning
to compare recorded state with actual Azure resources.

## Authentication

GitHub Actions authenticates to Azure using OIDC
and a dedicated planning identity.

## Execution

Drift detection runs weekly and supports manual execution.

## Testing

A temporary Azure Virtual Network tag was manually added
to simulate infrastructure drift.

The workflow was executed to verify detection.

## Remediation

The temporary change was removed and drift detection
was executed again.

## Limitations

Drift detection only evaluates infrastructure tracked
by Terraform state.

The workflow does not automatically remediate drift.