<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Private PKI SDK: Fetch CA certificates, chains, CRLs and OCSP answers of your HiTechCloud private CA"></p>

# HiTechCloud Private PKI SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for the public repository of HiTechCloud Private PKI, where each customer CA publishes its certificates and revocation data. For developers who configure trust or check revocation. No key is needed. Creating and managing a CA is done in the portal, not here.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-pki-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-pki-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="What the repository publishes: CA certificates; Chain file; Revocation lists; OCSP; 11 generated clients; No API key to manage"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Get the chain → Verify the signature → Ask OCSP → Decide"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://pki-repo.hitechcloud.vn` |
| Authentication | None (public endpoints) |
| Portal (keys, settings) | <https://pki.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/sdk> |
| Laravel package | [hitechcloudvn/hitechcloud-pki-laravel](https://github.com/hitechcloudvn/hitechcloud-pki-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-pki-sdk/releases/download/v0.2.1/hitechcloud-pki-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-pki @ git+https://github.com/hitechcloudvn/hitechcloud-pki-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-pki-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/pki-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/pki-sdk)) |
| Java 17+ | download `hitechcloud-pki-0.2.1.jar` from the release (Maven `vn.hitechcloud:hitechcloud-pki:0.2.1` once published) |
| C# / .NET 8 | download `HiTechCloud.Pki.0.2.1.nupkg` from the release (`dotnet add package HiTechCloud.Pki` once published) |
| Ruby 3.1+ | `gem "hitechcloud-pki", git: "https://github.com/hitechcloudvn/hitechcloud-pki-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-pki` ([crates.io](https://crates.io/crates/hitechcloud-pki)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-pki-kotlin:0.2.1")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-pki-sdk.git", from: "0.2.1")`, product `HiTechCloudPki` |
| Dart 3.3+ / Flutter | `hitechcloud_pki: {git: {url: https://github.com/hitechcloudvn/hitechcloud-pki-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_pki` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Pki } from "hitechcloud-pki";

const client = new Pki();
```

**Python**

```python
from hitechcloud_pki import Pki

client = Pki()  # reads HITECHCLOUD_PKI_* from the environment
```

**Go**

```go
client, err := pki.NewClient(pki.Options{}) // reads HITECHCLOUD_PKI_*
```

**Kotlin**

```kotlin
val client = Pki() // reads HITECHCLOUD_PKI_*
```

**Swift**

```swift
let client = try Pki() // reads HITECHCLOUD_PKI_*
```

**Dart / Flutter**

```dart
final client = Pki(); // reads HITECHCLOUD_PKI_*
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_PKI_URL` | Base URL (default `https://pki-repo.hitechcloud.vn`) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> No key is needed. `{slug}` is the 10-character repository ID shown in the portal. The repository is also served over plain HTTP for the AIA and CDP addresses inside certificates.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `repository` | GET | `/{slug}/root.crt` | Root CA certificate (DER, application/pkix-cert). |
| `repository` | GET | `/{slug}/issuing.crt` | Issuing CA certificate (DER). |
| `repository` | GET | `/{slug}/chain.pem` | Issuing + root certificates (PEM, application/x-pem-file). |
| `repository` | GET | `/{slug}/root.crl` | Root CRL (DER, application/pkix-crl, cached 300 s). |
| `repository` | GET | `/{slug}/issuing.crl` | Issuing CA CRL (DER). |
| `ocsp` | POST | `/{slug}/ocsp` | OCSP request (RFC 6960, DER body ≤4 KB) → application/ocsp-response. |
| `ocsp` | GET | `/{slug}/ocsp/{request_b64}` | OCSP GET with base64(url)-encoded DER request (8..2048 chars). |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error":"repo_not_found"} 404; plain 400/413 for malformed OCSP`.

## Limits

Per IP: bursts of 40 requests to the repository and 20 to OCSP.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
