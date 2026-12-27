// Example (not a test): credentials come from HITECHCLOUD_PKI_KEY.
using System;
using System.Threading.Tasks;
using HiTechCloud.Pki;

namespace HiTechCloud.Pki.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new PkiClient();
            try
            {
                await Task.CompletedTask;
                Console.WriteLine("Client ready: " + client.Transport.BaseUrl);
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
