import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

/**
 * 示例：使用Kotlin协程发起网络请求
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun makeNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin-App/1.0")
            
            val responseCode = connection.responseCode
            println("Response Code: $responseCode")
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 执行多个并发网络请求的示例
     */
    suspend fun makeMultipleRequests() {
        println("发起多个网络请求...")
        
        val urls = listOf(
            "https://httpbin.org/get",
            "https://jsonplaceholder.typicode.com/posts/1",
            "https://api.github.com/users/octocat"
        )
        
        // 使用async并发发起请求
        val deferredResults = urls.map { url ->
            async { makeNetworkRequest(url) }
        }
        
        // 等待所有请求完成
        deferredResults.awaitAll().forEachIndexed { index, result ->
            println("请求 ${index + 1} 完成，响应长度: ${result.length}")
        }
    }
}

/**
 * 主函数演示协程网络请求
 */
fun main() = runBlocking {
    val networkExample = NetworkRequestWithCoroutines()
    
    try {
        // 发起单个请求
        println("=== 单个网络请求示例 ===")
        val response = networkExample.makeNetworkRequest("https://httpbin.org/get")
        println("响应预览: ${response.take(200)}...")
        
        println("\n=== 并发网络请求示例 ===")
        // 发起多个并发请求
        networkExample.makeMultipleRequests()
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
    
    println("\n所有网络请求完成!")
}