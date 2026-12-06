using System.Text.Json.Serialization;

var builder = WebApplication.CreateBuilder(args);
builder.Services.ConfigureHttpJsonOptions(options =>
    options.SerializerOptions.NumberHandling = JsonNumberHandling.Strict);
builder.Services.AddOpenApi();
var app = builder.Build();

// A synthetic endpoint. No database, credentials, or network services are needed.
app.MapPost("/orders", (NewOrder order) =>
    TypedResults.Created("/orders/demo", new OrderReceipt(order.Sku, order.Quantity)));
app.Run();

public sealed record NewOrder(string Sku, int Quantity);
public sealed record OrderReceipt(string Sku, int Quantity);
