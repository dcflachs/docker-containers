FROM golang:1.12-alpine3.11
MAINTAINER dcflachs

RUN \
	apk add --no-cache --virtual build-dependencies \
		ca-certificates curl unzip && \
	curl -LJO https://github.com/dcflachs/docker-proxy-acl/archive/master.zip && \
	unzip docker-proxy-acl-master.zip && \
	mkdir -p /go/src/app/proxy/ && \
	mkdir -p /go/src/app/vendor/ && \
	cp docker-proxy-acl-master/docker-proxy-acl.go /go/src/app && \
	cp -r docker-proxy-acl-master/proxy/ /go/src/app/ && \
	cp -r docker-proxy-acl-master/vendor/ /go/src/app/ && \
	rm docker-proxy-acl-master.zip && \
	rm -R docker-proxy-acl-master && \
	apk del build-dependencies

WORKDIR /go/src/app

ENV OPTIONS="-a containers"

CMD (rm -f /tmp/docker-proxy-acl/docker.sock || rmdir /tmp/docker-proxy-acl/docker.sock) ; go run docker-proxy-acl.go $OPTIONS
