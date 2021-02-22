#!/bin/sh

MKDOC_CONFIG="mkdocs-public.yml"
docker run --rm -v $(pwd):/docs -v $(pwd)/lightgallery-markdown/lightgallery.py:/usr/local/lib/python3.8/lightgallery.py squidfunk/mkdocs-material build -c -f ${MKDOC_CONFIG}