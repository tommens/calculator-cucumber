# Security Policy

## About this project

This repository contains a simple calculator that is used for **teaching purposes**
(software engineering, testing and behaviour-driven development with Cucumber).
It is not intended to be deployed or used in production environments.
Nevertheless, security issues are taken seriously, both in the code and in the
CI/CD workflows and dependencies of this repository.

## Supported versions

Only the latest version of the code on the `master` branch is supported.
Security fixes are not backported to older releases.

| Version                  | Supported          |
| ------------------------ | ------------------ |
| latest `master`          | :white_check_mark: |
| older releases and forks | :x:                |

## Reporting a vulnerability

**Please do not report security vulnerabilities through public GitHub issues,
pull requests or discussions.**

Instead, report them privately via GitHub's private vulnerability reporting:

1. Go to the [Security tab](https://github.com/tommens/calculator-cucumber/security) of this repository.
2. Click on **Report a vulnerability**.
3. Describe the problem, including the steps to reproduce it, the affected files or
   workflows, and (if possible) a suggested fix.

You can expect an initial response within two weeks.
If the vulnerability is confirmed, it will be fixed on the `master` branch, and you
will be credited in the corresponding security advisory (unless you prefer to remain anonymous).

## Automated security measures

This repository uses several automated tools to detect security problems early:

- **CodeQL** code scanning for security vulnerabilities in the Java code
- **Dependabot** to keep Maven dependencies and GitHub Actions up to date
- **Dependency Review** to flag pull requests that introduce known-vulnerable dependencies
- **OpenSSF Scorecard** to assess supply-chain security practices
- **Harden-Runner** to monitor network traffic of the GitHub Actions workflows
