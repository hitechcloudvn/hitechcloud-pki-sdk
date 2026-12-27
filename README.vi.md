> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud Private PKI — Public Repository

[![CI](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Kho công khai (không xác thực) của từng CA khách: chứng thư gốc/trung gian, chuỗi, CRL và OCSP. Quản lý CA chỉ qua cổng hoặc MCP khách hàng.

Bộ SDK chính thức cho **HiTechCloud Private PKI — Public Repository** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 7 endpoint trong 2 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://pki-repo.hitechcloud.vn` |
| Xác thực | Không cần (endpoint công khai) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://pki.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/sdk> |
| Package Laravel | [hitechcloudvn/hitechcloud-pki-laravel](https://github.com/hitechcloudvn/hitechcloud-pki-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_PKI_URL` | URL gốc (mặc định `https://pki-repo.hitechcloud.vn`) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-pki-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-pki-sdk/releases/download/v0.2.0/hitechcloud-pki-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-pki @ git+https://github.com/hitechcloudvn/hitechcloud-pki-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-pki-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/pki-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/pki-sdk)) |
| Java 17+ | tải `hitechcloud-pki-0.2.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-pki:0.2.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Pki.0.2.0.nupkg` trong release (`dotnet add package HiTechCloud.Pki` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-pki", git: "https://github.com/hitechcloudvn/hitechcloud-pki-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-pki` ([crates.io](https://crates.io/crates/hitechcloud-pki)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-pki-kotlin:0.2.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-pki-sdk.git", from: "0.2.0")`, product `HiTechCloudPki` |
| Dart 3.3+ / Flutter | `hitechcloud_pki: {git: {url: https://github.com/hitechcloudvn/hitechcloud-pki-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_pki` khi đã lên pub.dev) |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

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

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

Nginx giới hạn theo IP: kho chứng thư burst 40, OCSP burst 20.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
