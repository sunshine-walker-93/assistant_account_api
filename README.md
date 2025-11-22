# Assistant Account API

This repository contains the Protocol Buffer definitions and generated Go code for the Assistant Account service gRPC API.

## Structure

```
.
├── proto/              # Protocol Buffer definition files
│   └── user/v1/       # User service API definitions
├── pkg/               # Generated Go code
│   └── pb/            # Protocol Buffer generated code
├── scripts/            # Build scripts
└── go.mod             # Go module definition
```

## Prerequisites

- Go 1.25.0 or later
- `protoc` (Protocol Buffer compiler)
- `protoc-gen-go` plugin
- `protoc-gen-go-grpc` plugin

Install the Go plugins:
```bash
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
```

## Generating Code

Run the generation script:
```bash
./scripts/gen-proto.sh
```

Or manually:
```bash
protoc \
  -I proto \
  --go_out=. --go_opt=module=github.com/sunshine-walker-93/assistant_account_api \
  --go-grpc_out=. --go-grpc_opt=module=github.com/sunshine-walker-93/assistant_account_api \
  $(find proto -name '*.proto')
```

## Usage

Other services can import this module:

```go
import (
    userpb "github.com/sunshine-walker-93/assistant_account_api/pkg/pb/user/v1"
)
```

Add to your `go.mod`:
```bash
go get github.com/sunshine-walker-93/assistant_account_api@latest
```

## API Definitions

### User Service (`user.v1.UserService`)

- `Register` - Register a new user
- `Login` - Login with username/email and password
- `GetUser` - Get user by ID
- `UpdateUser` - Update user information

See `proto/user/v1/user.proto` for detailed message definitions.

## Versioning

This module follows semantic versioning. Tag releases appropriately:
```bash
git tag v1.0.0
git push origin v1.0.0
```

