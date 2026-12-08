.PHONY: test lint release clean

test: lint
	bash tests/smoke.sh

lint:
	find bin lib tests completions -type f -exec bash -n {} \;
	bash -n install.sh uninstall.sh release.sh

release:
	./release.sh 1.0.0

clean:
	rm -rf dist