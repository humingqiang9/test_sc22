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
                new { Id = 1, Name = "Random Item 1", Value = new Random().Next(1, 100) },
                new { Id = 2, Name = "Random Item 2", Value = new Random().Next(1, 100) },
                new { Id = 3, Name = "Random Item 3", Value = new Random().Next(1, 100) }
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

            var randomItem = new { Id = id, Name = $"Random Item {id}", Value = new Random().Next(1, 100) };
            return Ok(randomItem);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("POST request received with data: {Data}", data);
            
            // In a real application, you would process the data here
            return Ok(new { Message = "Data received successfully", ReceivedData = data });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            _logger.LogInformation("PUT request received for ID: {Id} with data: {Data}", id, data);
            
            // In a real application, you would update the resource here
            return Ok(new { Message = $"Resource {id} updated successfully", ReceivedData = data });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            _logger.LogInformation("DELETE request received for ID: {Id}", id);
            
            // In a real application, you would delete the resource here
            return Ok(new { Message = $"Resource {id} deleted successfully" });
        }
    }
}