# ASP.NET Core: catch a stale API example

This uses a real OpenAPI 3.1 document emitted by the build of a small .NET 10 Minimal API. The application does not need to keep running, and the example does not use a database, API credentials or real data.

From a fresh clone, with the .NET 10 SDK and Python 3.10+ installed:

```sh
python -m venv .venv
source .venv/bin/activate
python -m pip install .
python examples/aspnet-core/verify.py
```

On Windows PowerShell use `.venv\Scripts\Activate.ps1` instead of `source`.

The [current guide](orders.md) passes: it sends `"quantity": 2`. The [stale guide](stale.md) uses `"quantity": "2"`; the CLI exits 1 and points to `examples/aspnet-core/stale.md:5: /quantity`. The verification script itself exits 0 only if both behaviors are observed. The failed example is intentional and should not be included in your own CI invocation.

## Copy into your API's CI

1. Configure [build-time OpenAPI generation](https://learn.microsoft.com/en-us/aspnet/core/fundamentals/openapi/aspnetcore-openapi?view=aspnetcore-10.0) and emit an OpenAPI 3.1 JSON document.
2. Add `contract POST /orders request` after `json` on the opening code fence in your Markdown, substituting your own method and exact OpenAPI route.
3. After installing .NET, Python, and Contract Snippets from a reviewed revision of this repo, add a step like the following. Substitute your project, generated file, and Markdown paths.

```yaml
- name: Check API examples
  run: |
    dotnet build src/MyApi/MyApi.csproj
    contract-snippets --spec src/MyApi/obj/openapi/my-api.json docs/orders.md
```

The checker validates against the generated contract. It does not send requests, test authentication, or replace integration tests.
