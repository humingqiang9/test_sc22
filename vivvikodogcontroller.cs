using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class VivvikodogController : ControllerBase
    {
        private readonly ILogger<VivvikodogController> _logger;

        public VivvikodogController(ILogger<VivvikodogController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = "Random Item",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}",
                Value = new Random().NextDouble(),
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] RandomInputModel input)
        {
            if (input == null)
                return BadRequest("Input cannot be null");

            var result = new {
                ProcessedId = new Random().Next(1, 1000),
                OriginalInput = input,
                ProcessedAt = DateTime.UtcNow
            };

            return CreatedAtAction(nameof(Get), new { id = result.ProcessedId }, result);
        }

        public class RandomInputModel
        {
            public string? Name { get; set; }
            public int Value { get; set; }
        }
    }
}