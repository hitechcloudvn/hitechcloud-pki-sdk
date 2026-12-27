"""Example: credentials come from HITECHCLOUD_PKI_KEY."""

from hitechcloud_pki import ApiError, Pki


def main() -> None:
    client = Pki()
    try:
        print("Client ready:", client.transport.base_url)
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
