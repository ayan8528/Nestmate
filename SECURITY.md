# Security

Please do not publish suspected vulnerabilities in a public issue.

Open a private GitHub Security Advisory for this repository, or contact the
maintainer through the private channel configured for the deployment. Include
the affected URL or file, reproduction steps, impact, and a safe way to reach
you. Do not include passwords, access tokens, identity documents, or private
user data in a report.

Nestmate does not promise a response time. Do not test against accounts or
data that you do not own.

The current single-file deployment uses inline JavaScript and CSS, so its CSP
still permits `unsafe-inline`. Before production launch, move the inline code
to hashed or nonce-protected assets. Public profile and listing photos are
currently designed as public objects; confirm that this exposure is intended.

