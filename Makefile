.PHONY: gen-proto clean test

# Generate Protocol Buffer code
gen-proto:
	@echo "Generating Protocol Buffer code..."
	@./scripts/gen-proto.sh

# Clean generated files
clean:
	@echo "Cleaning generated files..."
	@rm -rf pkg/pb

# Run tests (if any)
test:
	@go test ./...

# Install dependencies
deps:
	@go mod download
	@go mod tidy

# Verify code generation
verify: gen-proto
	@echo "Verifying generated code..."
	@go build ./...

