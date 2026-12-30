<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Private PKI: Lấy chứng thư CA, chuỗi, CRL và phản hồi OCSP của CA riêng tại HiTechCloud"></p>

# SDK HiTechCloud Private PKI

[English](README.md) · **Tiếng Việt**

Bộ thư viện đọc kho công khai của HiTechCloud Private PKI, nơi mỗi CA của khách đăng chứng thư và dữ liệu thu hồi. Dành cho lập trình viên cần cấu hình tin cậy hoặc kiểm tra thu hồi. Không cần khoá. Tạo và quản lý CA thực hiện trong cổng, không phải ở đây.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-pki-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-pki-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Kho công khai có những gì: Chứng thư CA; Tệp chuỗi; Danh sách thu hồi; OCSP; 11 client sinh tự động; Không cần quản lý khoá"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Lấy chuỗi → Kiểm chữ ký → Hỏi OCSP → Quyết định"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://pki-repo.hitechcloud.vn` |
| Xác thực | Không cần (endpoint công khai) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://pki.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/sdk> |
| Package Laravel | [hitechcloudvn/hitechcloud-pki-laravel](https://github.com/hitechcloudvn/hitechcloud-pki-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-pki-sdk/releases/download/v0.2.1/hitechcloud-pki-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-pki @ git+https://github.com/hitechcloudvn/hitechcloud-pki-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-pki-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/pki-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/pki-sdk)) |
| Java 17+ | tải `hitechcloud-pki-0.2.1.jar` trong release (Maven `vn.hitechcloud:hitechcloud-pki:0.2.1` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Pki.0.2.1.nupkg` trong release (`dotnet add package HiTechCloud.Pki` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-pki", git: "https://github.com/hitechcloudvn/hitechcloud-pki-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-pki` ([crates.io](https://crates.io/crates/hitechcloud-pki)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-pki-kotlin:0.2.1")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-pki-sdk.git", from: "0.2.1")`, product `HiTechCloudPki` |
| Dart 3.3+ / Flutter | `hitechcloud_pki: {git: {url: https://github.com/hitechcloudvn/hitechcloud-pki-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_pki` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { Pki } from "hitechcloud-pki";

const client = new Pki();
```

**Python**

```python
from hitechcloud_pki import Pki

client = Pki()  # đọc HITECHCLOUD_PKI_* từ biến môi trường
```

**Go**

```go
client, err := pki.NewClient(pki.Options{}) // đọc HITECHCLOUD_PKI_*
```

**Kotlin**

```kotlin
val client = Pki() // đọc HITECHCLOUD_PKI_*
```

**Swift**

```swift
let client = try Pki() // đọc HITECHCLOUD_PKI_*
```

**Dart / Flutter**

```dart
final client = Pki(); // đọc HITECHCLOUD_PKI_*
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_PKI_URL` | URL gốc (mặc định `https://pki-repo.hitechcloud.vn`) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Không cần khoá. `{slug}` là mã kho 10 ký tự hiện trong cổng. Kho cũng phục vụ qua HTTP thường cho các địa chỉ AIA và CDP ghi trong chứng thư.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `repository` | GET | `/{slug}/root.crt` | Chứng thư CA gốc (DER). |
| `repository` | GET | `/{slug}/issuing.crt` | Chứng thư CA phát hành (DER). |
| `repository` | GET | `/{slug}/chain.pem` | Chuỗi chứng thư phát hành + gốc (PEM). |
| `repository` | GET | `/{slug}/root.crl` | CRL của CA gốc (DER). |
| `repository` | GET | `/{slug}/issuing.crl` | CRL của CA phát hành (DER). |
| `ocsp` | POST | `/{slug}/ocsp` | Yêu cầu OCSP (DER ≤ 4 KB) → application/ocsp-response. |
| `ocsp` | GET | `/{slug}/ocsp/{request_b64}` | OCSP GET với yêu cầu DER mã hoá base64/base64url. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error":"repo_not_found"} 404; plain 400/413 for malformed OCSP`.

## Giới hạn

Theo IP: burst 40 yêu cầu tới kho chứng thư và 20 yêu cầu tới OCSP.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
