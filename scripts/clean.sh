#!/usr/bin/env bash

rm .secrets
if [[ $? -eq 1 ]]; then
    echo "Failed to delete file '.secrets'";
    exit 1;
fi

rm .seed
if [[ $? -eq 1 ]]; then
    echo "Failed to delete file '.seed'";
    exit 1;
fi

rm .output
if [[ $? -eq 1 ]]; then
    echo "Failed to delete file '.output'";
    exit 1;
fi

rm -rf inst
if [[ $? -eq 1 ]]; then
    echo "Failed to delete directory 'inst'";
    exit 1;
fi

echo "deleted '.secret', '.seed', '.output' and 'inst/'"
