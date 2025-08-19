.DEFAULT_GOAL := build

# Declare phony targets to prevent conflicts with file names
.PHONY: fmt vet build

# The 'build' target now depends on 'fmt' and 'vet'
# Both will run before 'go build' is executed.
build: fmt vet
	go build

# The 'vet' target now only runs the vet command
vet:
	go vet ./...

# The 'fmt' target is unchanged
fmt:
	go fmt ./...