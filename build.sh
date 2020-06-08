#!/bin/sh

docker run -v $(pwd):/docs squidfunk/mkdocs-material build -c
