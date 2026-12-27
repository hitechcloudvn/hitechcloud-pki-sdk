// Example: credentials come from HITECHCLOUD_PKI_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-pki-kotlin:0.2.0.
package vn.hitechcloud.kotlin.pki.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.pki.ApiException
import vn.hitechcloud.kotlin.pki.Pki

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Pki()
        try {
            println("Client ready: ${client.transport.baseUrl}")
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
