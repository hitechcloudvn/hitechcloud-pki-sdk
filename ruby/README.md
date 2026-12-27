# hitechcloud-pki (Ruby)

Official Ruby SDK for HiTechCloud Private PKI — Public Repository. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-pki", git: "https://github.com/hitechcloudvn/hitechcloud-pki-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/pki"

client = HiTechCloudPki::Client.new # reads HITECHCLOUD_PKI_URL
```

Errors inherit from `HiTechCloudPki::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
