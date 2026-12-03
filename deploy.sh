
#!/bin/bash

set -euo pipefail

TARGET="${TARGET:-dev}"

echo "Deploying Databricks notebooks"
echo "Environment: $TARGET"

# Validate
databricks bundle validate -t "$TARGET"

# Deploy notebook files
databricks bundle deploy -t "$TARGET"

echo "Notebook deployment completed successfully!"
