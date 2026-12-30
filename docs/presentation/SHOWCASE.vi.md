<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Private PKI"></p>

# Showcase: SDK HiTechCloud Private PKI

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Lấy chứng thư CA, chuỗi, CRL và phản hồi OCSP của CA riêng tại HiTechCloud.

Tải về: [PowerPoint](hitechcloud-pki-sdk-vi.pptx) · [PDF](hitechcloud-pki-sdk-vi.pdf)

## Dữ liệu tin cậy lấy tận gốc

| Trước đây | Với dự án này |
| --- | --- |
| Chứng thư gốc được chuyền tay qua tệp đính kèm | Script cài đặt tải chuỗi chứng thư từ kho công khai |
| Chứng thư đã thu hồi vẫn được chấp nhận | Chỉ một lời gọi là có dữ liệu OCSP hoặc CRL |
| Nhóm di động và nhóm máy chủ hiểu API mỗi bên một kiểu | Client Kotlin, Swift, Dart theo cùng quy tắc với client phía máy chủ |
| Xử lý lỗi bằng cách so mã trạng thái từng chỗ | Lỗi có kiểu riêng: xác thực, không tìm thấy, vượt giới hạn và các loại khác |

## Kho công khai có những gì

<img src="images/features-vi.png" alt="Chứng thư CA; Tệp chuỗi; Danh sách thu hồi; OCSP; 11 client sinh tự động; Không cần quản lý khoá">

## Kiểm tra một chứng thư

<img src="images/flow-vi.png" alt="Lấy chuỗi → Kiểm chữ ký → Hỏi OCSP → Quyết định">

## Một manifest, mười một client

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 7 endpoint |
| Nhóm endpoint: 2 | repository, ocsp |
| hitechcloud-pki-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Từ cài đặt đến yêu cầu đầu tiên

1. Ghi lại mã kho 10 ký tự của CA trong cổng quản lý
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/pki-sdk
cargo add hitechcloud-pki

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-pki-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1
```

## Giới hạn và trách nhiệm

- **Chỉ truyền dữ liệu thô.** SDK chuyển dữ liệu DER, PEM; việc phân tích do thư viện mật mã của bạn đảm nhận
- **Chỉ đọc.** Cấp và thu hồi chứng thư thực hiện trong cổng quản lý
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-pki-sdk-vi.pdf)
