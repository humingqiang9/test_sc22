using Microsoft.AspNetCore.Mvc;

namespace Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var data = new
            {
                message = "Hello from RandomController!",
                timestamp = DateTime.UtcNow,
                randomValue = new Random().Next(1, 100)
            };
            return Ok(data);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var data = new
            {
                id = id,
                message = $"Item {id} retrieved successfully",
                description = "This is a randomly generated controller"
            };
            return Ok(data);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            var response = new
            {
                message = "Item created successfully",
                receivedValue = value,
                id = new Random().Next(1, 1000)
            };
            return CreatedAtAction(nameof(Get), new { id = response.id }, response);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            var response = new
            {
                message = $"Item {id} updated successfully",
                receivedValue = value
            };
            return Ok(response);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var response = new
            {
                message = $"Item {id} deleted successfully"
            };
            return Ok(response);
        }
    }
}