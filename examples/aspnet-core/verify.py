"""Build the sample and check both examples with the installed CLI."""
from pathlib import Path
import subprocess

example = Path(__file__).resolve().parent
project = example / "OrdersApi"
spec = project / "obj" / "openapi" / "orders-api.json"
# Do not let an old generated artifact stand in for a fresh build.
spec.unlink(missing_ok=True)
subprocess.run(["dotnet", "build", str(project / "OrdersApi.csproj")], check=True)

command = ["contract-snippets", "--spec", str(spec)]
subprocess.run(command + ["examples/aspnet-core/orders.md"], check=True, cwd=example.parents[1])
stale = subprocess.run(command + ["examples/aspnet-core/stale.md"], cwd=example.parents[1],
                       capture_output=True, text=True)
print(stale.stdout, end="")
print(stale.stderr, end="")
if stale.returncode != 1 or "stale.md:5: /quantity:" not in stale.stderr or "integer" not in stale.stderr:
    raise SystemExit("Expected the stale snippet to fail specifically at /quantity")
