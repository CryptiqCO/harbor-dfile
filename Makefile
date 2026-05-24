.PHONY: image
image:
	DOCKER_BUILDKIT=1 docker build -t harbor-dfile .

