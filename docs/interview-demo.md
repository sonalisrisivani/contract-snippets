# Two-minute interview demo

Before recording, create the [clean Orders API consumer](github-action.md#reproduce-with-a-clean-consumer), build it once, and prepare the passing and failing run logs. Open the consumer workflow, its README, and the log with the error.

| Time | Show | Say |
| --- | --- | --- |
| 0:00–0:25 | Show `OrdersApi/Program.cs` and the README request. | “This .NET API expects an integer quantity. Its build emits the OpenAPI schema. A README example can drift while both the API and the docs build still succeed.” |
| 0:25–0:50 | Show the workflow building the API and calling the action. Point to the generated spec path and README input. Show the passing run. | “A team can add this one action step after its existing build. The checker reads the generated schema and checks the JSON blocks marked with an operation.” |
| 0:50–1:20 | Change `"quantity":2` to `"quantity":"2"`, then show the failing run. | “The example is still valid JSON, but it breaks the contract. CI points to README line five and the exact JSON field, `/quantity`. The schema expects an integer.” |
| 1:20–2:00 | Restore the integer and show the passing rerun. | “The same workflow passes after the doc fix. This checks schema drift offline. Endpoint behavior and authentication still belong in integration tests.” |

Identify the runner used for each log when recording. Queue times vary, so use prepared logs for the two-minute cut.
