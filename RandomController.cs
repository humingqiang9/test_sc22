using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        [HttpGet]
        public IEnumerable<string> Get()
        {
            return Summaries;
        }

        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= Summaries.Length)
            {
                return NotFound();
            }
            
            return Summaries[id];
        }

        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            // Example POST method
            return Ok(new { message = "Value received", value });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            // Example PUT method
            return Ok(new { message = $"Value updated for ID {id}", value });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // Example DELETE method
            return Ok(new { message = $"Item with ID {id} deleted" });
        }
    }
}