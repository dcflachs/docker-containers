#!/bin/sh

if [ -z "$OPTIONS" ]; then
    OPTIONS="-a containers"
fi

# Clean up the socket file or directory
rm -f /tmp/docker-proxy-acl/docker.sock || rmdir /tmp/docker-proxy-acl/docker.sock

# Run the Go program
exec go run docker-proxy-acl.go $OPTIONS
