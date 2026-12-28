# Based on https://github.com/nextcloud/xwiki/blob/main/Makefile

app_name=$(notdir $(CURDIR))
appstore_build_directory=$(CURDIR)/build/artifacts/appstore
appstore_package_name=$(appstore_build_directory)/$(app_name)

all: appstore

# Builds the source package for the app store, ignores php and js tests
.PHONY: appstore
appstore:
	rm -rf $(appstore_build_directory)
	mkdir -p $(appstore_build_directory)
	tar cvzf $(appstore_package_name).tar.gz \
		--exclude-vcs \
		--exclude="../$(app_name)/build" \
		--exclude="../$(app_name)/tests" \
		--exclude="../$(app_name)/composer.*" \
		--exclude="../$(app_name)/js/*.map" \
		--exclude="../$(app_name)/js/*.log" \
		--exclude="../$(app_name)/package.json" \
		--exclude="../$(app_name)/node_modules" \
		--exclude="../$(app_name)/vendor" \
		--exclude="../$(app_name)/src" \
		--exclude="../$(app_name)/.*" \
		--exclude="../$(app_name)/Makefile" \
		--exclude="../$(app_name)/eslint.config.js" \
		--exclude="../$(app_name)/stylelint.config.js" \
		--exclude="../$(app_name)/webpack.config.js" \
		--exclude="../$(app_name)/package-lock.json" \
	../$(app_name)

.PHONY: test
test: composer
	$(CURDIR)/vendor/phpunit/phpunit/phpunit -c phpunit.xml
	$(CURDIR)/vendor/phpunit/phpunit/phpunit -c phpunit.integration.xml
