# Create /Json folder
New-Item -ItemType Directory -Path ./Json -Force

# --- middleware_pipeline.json ---
@'
{
  "title": "Middleware Pipeline",
  "description": "Defines the sequence of middleware components in the ASP.NET Core pipeline.",
  "components": [
    {
      "name": "LoggingMiddleware",
      "purpose": "Capture request/response logs",
      "order": 1,
      "codeExample": {
        "input": "GET /api/products",
        "output": "Console logs: Request:/api/products, Response:200",
        "code": "public async Task Invoke(HttpContext ctx) { Console.WriteLine($\"Request:{ctx.Request.Path}\"); await _next(ctx); Console.WriteLine($\"Response:{ctx.Response.StatusCode}\"); }"
      }
    },
    {
      "name": "AuthMiddleware",
      "purpose": "Handle authentication",
      "order": 2,
      "codeExample": {
        "input": "Request with missing JWT",
        "output": "Response 401 Unauthorized",
        "code": "public async Task Invoke(HttpContext ctx) { if(!ctx.User.Identity.IsAuthenticated) { ctx.Response.StatusCode=401; return; } await _next(ctx); }"
      }
    }
  ]
}
'@ | Set-Content ./Json/middleware_pipeline.json

# --- di_container.json ---
@'
{
  "title": "Dependency Injection Container",
  "description": "Schema for services registered in DI.",
  "services": [
    {
      "name": "IProductService",
      "lifetime": "Scoped",
      "implementation": "ProductService",
      "codeExample": {
        "input": "Request ProductService via constructor",
        "output": "Instance of ProductService injected",
        "code": "builder.Services.AddScoped<IProductService, ProductService>();"
      }
    }
  ]
}
'@ | Set-Content ./Json/di_container.json

# --- gitflow.json ---
@'
{
  "title": "GitFlow Workflow",
  "description": "Branching strategy for collaborative development.",
  "branches": [
    { "name": "main", "purpose": "Stable production code" },
    { "name": "develop", "purpose": "Integration branch" }
  ],
  "codeExample": {
    "input": "Developer starts new feature",
    "output": "Feature branch created from develop",
    "code": "git checkout -b feature/my-feature develop"
  }
}
'@ | Set-Content ./Json/gitflow.json

# --- microservices_resilience.json ---
@'
{
  "title": "Microservices Resilience Patterns",
  "patterns": [
    {
      "name": "Retry",
      "library": "Polly",
      "codeExample": {
        "input": "Transient HttpRequestException",
        "output": "Retry executed 3 times",
        "code": "Policy.Handle<HttpRequestException>().RetryAsync(3)"
      }
    },
    {
      "name": "Circuit Breaker",
      "library": "Polly",
      "codeExample": {
        "input": "5 consecutive failures",
        "output": "Circuit opened for 30s",
        "code": "Policy.Handle<HttpRequestException>().CircuitBreakerAsync(5, TimeSpan.FromSeconds(30))"
      }
    }
  ]
}
'@ | Set-Content ./Json/microservices_resilience.json

# --- jwt_flow.json ---
@'
{
  "title": "JWT Authentication Flow",
  "issuer": "demo-issuer",
  "audience": "demo-audience",
  "signingKey": "super-secret-key-123",
  "codeExample": {
    "input": "Login request with valid credentials",
    "output": "JWT issued with claims",
    "code": "builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme).AddJwtBearer(options => { options.TokenValidationParameters = new TokenValidationParameters { ValidateIssuer = true, ValidateAudience = true, ValidIssuer = \"demo-issuer\", ValidAudience = \"demo-audience\", IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(\"super-secret-key-123\")) }; });"
  }
}
'@ | Set-Content ./Json/jwt_flow.json

# --- azure_identity_keyvault.json ---
@'
{
  "title": "Azure Identity & KeyVault Integration",
  "identity": { "type": "Managed Identity" },
  "keyVault": { "name": "my-keyvault" },
  "codeExample": {
    "input": "Request secret JwtSigningKey",
    "output": "Secret value retrieved from KeyVault",
    "code": "var client = new SecretClient(new Uri(vaultUri), new DefaultAzureCredential()); var secret = client.GetSecret(\"JwtSigningKey\");"
  }
}
'@ | Set-Content ./Json/azure_identity_keyvault.json

# --- valuetask_vs_task.json ---
@'
{
  "title": "ValueTask vs Task",
  "comparison": [
    { "aspect": "Allocation", "task": "Always allocates", "valueTask": "Can avoid allocation" }
  ],
  "codeExample": {
    "input": "Call GetCountAsync()",
    "output": "Returns 42 without allocation",
    "code": "public async ValueTask<int> GetCountAsync() => 42;"
  }
}
'@ | Set-Content ./Json/valuetask_vs_task.json

# --- model_refactor.json ---
@'
{
  "title": "Model Refactor",
  "models": [
    { "name": "ProductDto", "purpose": "Data transfer object" },
    { "name": "ProductEntity", "purpose": "Persistence entity" }
  ],
  "codeExample": {
    "input": "Create new ProductDto",
    "output": "Immutable record created",
    "code": "public record ProductDto(int Id, string Name);"
  }
}
'@ | Set-Content ./Json/model_refactor.json

# --- high_load_strategy.json ---
@'
{
  "title": "High Load Strategy",
  "strategies": [
    { "name": "Caching", "tool": "Redis" },
    { "name": "Load Balancing", "tool": "NGINX" }
  ],
  "codeExample": {
    "input": "Request product list",
    "output": "Response served from Redis cache",
    "code": "services.AddStackExchangeRedisCache(options => options.Configuration = \"localhost:6379\");"
  }
}
'@ | Set-Content ./Json/high_load_strategy.json

# --- db_repositories.json ---
@'
{
  "title": "Database Repositories",
  "repositories": [
    {
      "name": "ProductRepository",
      "methods": ["GetAsync", "AddAsync"],
      "codeExample": {
        "input": "Call GetAsync(1)",
        "output": "Returns ProductEntity with Id=1",
        "code": "public async Task<ProductEntity> GetAsync(int id) => await _ctx.Products.FindAsync(id);"
      }
    }
  ]
}
'@ | Set-Content ./Json/db_repositories.json

Write-Host "✅ /Json folder and all schema files created with inputs, outputs, and code examples."