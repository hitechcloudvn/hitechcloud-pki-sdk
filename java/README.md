# HiTechCloud Private PKI — Public Repository — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-pki:0.1.0` (Java 17+).

```java
PkiClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_PKI_KEY"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
