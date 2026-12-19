.DEFAULT_GOAL := check
.PHONY: check
check:
	python3 -B -m unittest -v test_distribution
