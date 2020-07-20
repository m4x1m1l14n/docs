#!/bin/sh

docker run -v $(pwd):/docs -p8000:8000 squidfunk/mkdocs-material serve -a 0.0.0.0:8000