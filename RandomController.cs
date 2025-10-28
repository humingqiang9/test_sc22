using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValues = new[]
            {
                new { Id = 1, Name = "Item 1", Value = new Random().Next(1, 100) },
                new { Id = 2, Name = "Item 2", Value = new Random().Next(1, 100) },
                new { Id = 3, Name = "Item 3", Value = new Random().Next(1, 100) }
            };
            
            return Ok(randomValues);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var randomValue = new { Id = id, Name = $"Item {id}", Value = new Random().Next(1, 100) };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("POST request received");
            return Ok(new { message = "Data received successfully", receivedAt = DateTime.UtcNow });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            _logger.LogInformation($"PUT request for ID: {id}");
            return Ok(new { message = $"Data for ID {id} updated successfully", updatedAt = DateTime.UtcNow });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"DELETE request for ID: {id}");
            return Ok(new { message = $"Data for ID {id} deleted successfully", deletedAt = DateTime.UtcNow });
        }
    }
}