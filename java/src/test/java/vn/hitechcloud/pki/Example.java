// Example (not a test): credentials come from HITECHCLOUD_PKI_KEY.
package vn.hitechcloud.pki;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        PkiClient client = PkiClient.fromEnvironment();
        try {
            System.out.println("Client ready: " + client.transport().getBaseUrl());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
