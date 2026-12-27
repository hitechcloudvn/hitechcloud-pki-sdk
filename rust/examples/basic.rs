//! Example: credentials come from `HITECHCLOUD_PKI_KEY`.
//! Run with `cargo run --example basic`.

use hitechcloud_pki::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    println!("client ready: {}", client.transport().base_url());
    Ok(())
}
