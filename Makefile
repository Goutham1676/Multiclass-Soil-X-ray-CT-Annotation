.PHONY: help init test lint

help:
	@echo "init  - Create the Conda environment"
	@echo "test  - Run the tests"
	@echo "lint  - Check Python code with Ruff"

init:
	conda env create --prefix=./.envs -f environment.yml

test:
	python -m pytest

lint:
	ruff check soilct_segmentation
    