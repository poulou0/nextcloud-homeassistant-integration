![Home Assistant Integration, dasboard widget screenshot](img/screenshot2.jpg)

# Home Assistant Integration
Home assistant widgets for your nextcloud dashboard.

| Jinja2 template widget                                                                   | YAML widget                                                               |
| ---------------------------------------------------------------------------------------- | ------------------------------------------------------------------------- |
| [![Jinja2 template widget](img/template_widget-video.jpg)](https://youtu.be/XE_LRTAfVjA) | [![YAML widget](img/yaml_widget-video.jpg)](https://youtu.be/PjWH53rqYe8) |

## Development environment

### Requirements
`git` and `docker` are the 2 prerequisites.

To submit to the appstore `tar` and `openssl` are needed, plus the app's private key should be on `~/.nextcloud/certificates/integration_homeassistant.key`

### Nextcloud dev
Following https://github.com/juliushaertl/nextcloud-docker-dev#simple-master-setup
```shell
cd ~/Projects
git clone https://github.com/juliushaertl/nextcloud-docker-dev
cd nextcloud-docker-dev
./bootstrap.sh
docker compose up nextcloud
```
Go to `http://nextcloud.local` (`admin:admin` for credentials)
### App dev
```shell
cd ~/Projects/nextcloud-docker-dev
git clone git@github.com:poulou0/nextcloud-homeassistant-integration.git workspace/server/apps-extra/integration_homeassistant/
cd workspace/server/apps-extra/integration_homeassistant/
docker run --rm -it -v "$(pwd)":/app -w /app composer:latest install --prefer-dist
docker run --rm -it -u "$(id -u):$(id -g)" -v "$(pwd):/app" -w /app node:24-alpine npm install
docker run --rm -it -u "$(id -u):$(id -g)" -v "$(pwd):/app" -w /app node:24-alpine npm run watch
```
#### Maintenance commands that run on github actions
```shell
docker run --rm -it -u "$(id -u):$(id -g)" -v "$(pwd):/app" -w /app node:24-alpine npm run stylelint
docker run --rm -it -u "$(id -u):$(id -g)" -v "$(pwd):/app" -w /app node:24-alpine npm run stylelint:fix
docker run --rm -it -u "$(id -u):$(id -g)" -v "$(pwd):/app" -w /app node:24-alpine npm run lint
docker run --rm -it -u "$(id -u):$(id -g)" -v "$(pwd):/app" -w /app node:24-alpine npm run lint:fix

docker run --rm -it -v "$(pwd)":/app -w /app composer:latest run-script lint
docker run --rm -it -v "$(pwd)":/app -w /app composer:latest run-script cs:check
docker run --rm -it -v "$(pwd)":/app -w /app composer:latest run-script cs:fix

docker run --rm -it -v "$(pwd)":/app -w /app php:8.5-cli make test
```
#### Tips
During development, instead of running a new container every time for npm, I like to connect to one and run everything from there
```shell
docker run --rm -it -u "$(id -u):$(id -g)" -v "$(pwd):/app" -w /app node:24-alpine /bin/sh
```
## Publish to App Store

First get an account for the [App Store](http://apps.nextcloud.com/) then run:

```shell
rm -rf js/ node_modules/ && \
docker run --rm -it -u "$(id -u):$(id -g)" -v "$(pwd):/app" -w /app node:24-alpine npm install && \
docker run --rm -it -u "$(id -u):$(id -g)" -v "$(pwd):/app" -w /app node:24-alpine npm run build && \
make appstore
```
The archive is located in build/artifacts/appstore and can then be uploaded to the App Store.

Post it here according to the instructions: https://apps.nextcloud.com/developer/apps/releases/new

```shell
openssl dgst -sha512 -sign ~/.nextcloud/certificates/integration_homeassistant.key ~/Projects/nextcloud-docker-dev/workspace/server/apps-extra/integration_homeassistant/build/artifacts/appstore/integration_homeassistant.tar.gz | openssl base64
```

## Building the app

The app can be built by using the provided Makefile by running:

    make

This requires the following things to be present:
* make
* which
* tar: for building the archive
* curl: used if phpunit and composer are not installed to fetch them from the web
* npm: for building and testing everything JS, only required if a package.json is placed inside the **js/** folder

The make command will install or update Composer dependencies if a composer.json is present and also **npm run build** if a package.json is present in the **js/** folder. The npm **build** script should use local paths for build systems and package managers, so people that simply want to build the app won't need to install npm libraries globally, e.g.:

**package.json**:
```json
"scripts": {
    "test": "node node_modules/gulp-cli/bin/gulp.js karma",
    "prebuild": "npm install && node_modules/bower/bin/bower install && node_modules/bower/bin/bower update",
    "build": "node node_modules/gulp-cli/bin/gulp.js"
}
```

## Running tests
You can use the provided Makefile to run all tests by using:

    make test

This will run the PHP unit and integration tests and if a package.json is present in the **js/** folder will execute **npm run test**

Of course you can also install [PHPUnit](http://phpunit.de/getting-started.html) and use the configurations directly:

    phpunit -c phpunit.xml

or:

    phpunit -c phpunit.integration.xml

for integration tests
