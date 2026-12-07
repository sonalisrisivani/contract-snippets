# Check your .NET API examples in GitHub Actions

1. Configure [ASP.NET Core build-time OpenAPI generation](https://learn.microsoft.com/en-us/aspnet/core/fundamentals/openapi/aspnetcore-openapi?view=aspnetcore-10.0) to emit OpenAPI 3.1 JSON. Use the SDK your API targets.
2. Mark the opening fence of each example with the language and operation, for example `json contract POST /orders request`. Use your exact OpenAPI path and method. For a response, replace `request` with the exact status, such as `201`.
3. Add `.github/workflows/contract-snippets.yml`. Adjust the project and spec paths to match your build. This example uses the work branch for evaluation. Pin its reviewed full commit SHA for ongoing CI.

```yaml
name: Contract snippets
on: [push, pull_request]
permissions:
  contents: read
jobs:
  examples:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - uses: actions/setup-dotnet@v5
        with:
          dotnet-version: '10.0.x'
      - run: dotnet build OrdersApi/OrdersApi.csproj
      - uses: sonalisrisivani/contract-snippets@codex/reusable-action
        with:
          spec: OrdersApi/obj/openapi/orders-api.json
          markdown: README.md
```

For multiple Markdown files, use a YAML block with one path per line.

```yaml
markdown: |
  README.md
  docs/Order examples.md
```

Paths are relative to the checkout by default. Set `working-directory` if your project lives in a subdirectory. Use literal paths. The action uses Bash and installs its own Python checker from the referenced revision. The build and SDK remain part of your workflow.

If a sample drifts, the action fails with the Markdown file, opening fence line, and JSON Pointer. For example, `README.md:5: /quantity: '2' is not of type 'integer'` identifies both the location and the field to fix.

## Reproduce with a clean consumer

Clone this branch and run the following from its root with Bash and the .NET 10 SDK installed.

```sh
bash examples/aspnet-core/create-consumer.sh ../orders-consumer
cd ../orders-consumer
dotnet build OrdersApi/OrdersApi.csproj
```

Save the workflow above in the new repo. To try it locally with [act](https://github.com/nektos/act), use a runner image with Git and standard Ubuntu tooling, such as:

```sh
act push -P ubuntu-latest=catthehacker/ubuntu:act-latest
```

The first run should pass. Change just `"quantity":2` to `"quantity":"2"` in `README.md` and rerun. Expect the action to fail at `README.md:5: /quantity`. Restore the integer and rerun to pass again. These same steps work in a GitHub repository where you already have permission to run workflows.
