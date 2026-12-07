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

## Add the check to your API’s CI

Follow the [GitHub Action setup guide](../../docs/github-action.md) to use your generated spec and README in CI.
