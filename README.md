> **English** | [Tiếng Việt](README.vi.md)

# HiTechCloud Private PKI — Public Repository SDK

[![CI](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Public, unauthenticated repository of each customer CA: root/issuing certificates, chain, CRLs and OCSP responder. CA management itself is portal/MCP only.

Official SDKs for **HiTechCloud Private PKI — Public Repository** in 8 languages: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust. 7 endpoints in 2 groups, all generated from one manifest so every language behaves the same.

| | |
|---|---|
| API base URL | `https://pki-repo.hitechcloud.vn` |
| Authentication | None (public endpoints) |
| Portal (keys, settings) | <https://pki.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/sdk> |
| Laravel package | [hitechcloudvn/hitechcloud-pki-laravel](https://github.com/hitechcloudvn/hitechcloud-pki-laravel) |

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_PKI_URL` | Base URL (default `https://pki-repo.hitechcloud.vn`) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> No key. {slug} is the 10-character tenant repository id ([a-z2-9]{10}) shown in the portal. Also served over plain http for AIA/CDP use.

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/releases); registry publishing (npm, PyPI, Packagist, Maven Central, NuGet, RubyGems, crates.io) is prepared and switched on once the registry tokens are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-pki-sdk/releases/download/v0.1.0/hitechcloud-pki-0.1.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-pki @ git+https://github.com/hitechcloudvn/hitechcloud-pki-sdk@v0.1.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-pki-sdk/go@v0.1.0` |
| PHP 8.1+ | add `{"type": "vcs", "url": "https://github.com/hitechcloudvn/hitechcloud-pki-sdk"}` to `repositories`, then `composer require hitechcloud/pki-sdk:^0.1` |
| Java 17+ | download `hitechcloud-pki-0.1.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-pki:0.1.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Pki.0.1.0.nupkg` from the release (`dotnet add package HiTechCloud.Pki` once published) |
| Ruby 3.1+ | `gem "hitechcloud-pki", git: "https://github.com/hitechcloudvn/hitechcloud-pki-sdk", tag: "v0.1.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `hitechcloud-pki = { git = "https://github.com/hitechcloudvn/hitechcloud-pki-sdk", tag = "v0.1.0" }` |

## Quick start

**TypeScript**

```ts
import { Pki } from "hitechcloud-pki";

const client = new Pki({  });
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

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/)) has its own README, an example and tests.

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

Nginx limits: repository and OCSP zones with bursts of 40 and 20 per IP.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)
