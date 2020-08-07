#!/bin/sh

MKDOC_CONFIG="mkdocs-private.yml"
docker run -v $(pwd):/docs squidfunk/mkdocs-material build -c -f ${MKDOC_CONFIG}