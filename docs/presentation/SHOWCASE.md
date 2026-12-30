<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Private PKI SDK"></p>

# HiTechCloud Private PKI SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Fetch CA certificates, chains, CRLs and OCSP answers of your HiTechCloud private CA.

Download: [PowerPoint](hitechcloud-pki-sdk-en.pptx) · [PDF](hitechcloud-pki-sdk-en.pdf)

## Trust data straight from the source

| Before | With this project |
| --- | --- |
| Root certificates are passed around as attachments | Your setup script downloads the chain from the repository |
| A revoked certificate is still accepted | OCSP or CRL data is one method call away |
| The mobile team and the server team read the API differently | Kotlin, Swift and Dart clients follow the same rules as the server ones |
| Error handling means comparing status codes by hand | Errors arrive as types: authentication, not found, rate limit and more |

## What the repository publishes

<img src="images/features-en.png" alt="CA certificates; Chain file; Revocation lists; OCSP; 11 generated clients; No API key to manage">

## Checking one certificate

<img src="images/flow-en.png" alt="Get the chain → Verify the signature → Ask OCSP → Decide">

## One manifest, eleven clients

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 7 endpoints |
| Endpoint groups: 2 | repository, ocsp |
| hitechcloud-pki-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## From install to first request

1. Note the 10-character repository ID of your CA in the portal
2. Install the package for your language, see the Install table
3. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/pki-sdk
cargo add hitechcloud-pki

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-pki-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1
```

## Limits and duties

- **Raw bytes in and out.** The SDK transports DER and PEM data; parsing it is up to your crypto library
- **Read only.** Issuing or revoking certificates happens in the portal
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-pki-sdk-en.pdf)
