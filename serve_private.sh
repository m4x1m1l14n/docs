#!/bin/sh

MKDOC_CONFIG="mkdocs-private.yml"
# docker run -v $(pwd):/docs -p8000:8000 squidfunk/mkdocs-material serve -f ${MKDOC_CONFIG} -a 0.0.0.0:8000
docker run --rm -v $(pwd):/docs -v $(pwd)/lightgallery-markdown/lightgallery.py:/usr/local/lib/python3.8/lightgallery.py -p8000:8000 squidfunk/mkdocs-material serve -f ${MKDOC_CONFIG} -a 0.0.0.0:8000