# HiTechCloud Private PKI — Public Repository — .NET SDK

NuGet package: `HiTechCloud.Pki` (.NET 8).

```csharp
using HiTechCloud.Pki;

var client = new PkiClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_PKI_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.Pki.Tests`. See the repository [README](../README.md) for the full guide.
