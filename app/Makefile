fmt:
	go fmt main.go
	goimports -w .

build:
	docker buildx build --platform linux/amd64,linux/arm64 -t sanadhis/hello-world:latest .

push:
	docker buildx build --platform linux/amd64,linux/arm64 -t sanadhis/hello-world:latest --push .
