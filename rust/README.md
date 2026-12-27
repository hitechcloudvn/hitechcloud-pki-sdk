# hitechcloud-pki (Rust)

Official Rust SDK for HiTechCloud Private PKI — Public Repository. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-pki = { git = "https://github.com/hitechcloudvn/hitechcloud-pki-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_pki::{Client, Options};

# async fn run() -> Result<(), hitechcloud_pki::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_PKI_URL
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
