# Security Policy

---

## Scope

The scope of this policy spans all:

- libvirt configurations
- Ansible configurations/playbooks
- Docker Compose files
- Docker service config files
- Other inventory documentation present

## Security Philosophy

My security philosophy and approach regarding my infrastructure
is simply this: leave enough for things to be easily automated
or redeployed, but not enough to leave any crucial identifying information.

## Sensitive Information

Sensitive information that must never be committed under any circumstance 
includes:

- Private SSH keys for VMs or physical machines
- API keys
- GPG keys (unlikely in this repository, but worth mentioning anyway)
- Service passwords
- Database passwords
- Private certificates
- Other host-specific configuration

Not every internal IP or hostname is sensitive, though.

## Vulnerability Reporting

Do not address vulnerabilities in this repository publicly.
Send a private report via email, which should include:

- Date found
- Scope of the vulnerability (What it affects)
- What that vulnerability is
- Estimated priority (whether it's critical, or a lower priority issue)
- Suggestions on how to fix it

Email: [`ada_stephen@proton.me`](mailto:ada_stephen@proton.me)

## Disclosure Policy

- Refrain from writing a public issue or opening a discussion about the vulnerability.
- Vulnerabilities will therefore remain confidential.
- I'll review the report and assess its validity, and we'll communicate the exact findings
and severity of the situation.
- Every report with credibility will receive consideration. A baseless report will be ignored.

## Response Expectations

After sending a report, expect me to respond to it either within the hour or
the next day. I have a loose schedule, so I can respond to reports more quickly.
