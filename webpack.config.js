const path = require('path')
// we extend the Nextcloud webpack config
const webpackConfig = require('@nextcloud/webpack-vue-config')
// this is to enable eslint and stylelint during compilation
const DiagnosticsPlugin = require("diagnostics-webpack-plugin");

const isDev = process.env.NODE_ENV === 'development'
webpackConfig.devtool = isDev ? 'cheap-source-map' : 'source-map'

webpackConfig.stats = {
	colors: true,
	modules: false,
}

const appId = 'integration_homeassistant'
webpackConfig.entry = {
	templateWidget: { import: path.join(__dirname, 'src', 'templateWidget.js'), filename: appId + '-templateWidget.js' },
	yamlWidget: { import: path.join(__dirname, 'src', 'yamlWidget.js'), filename: appId + '-yamlWidget.js' },
	adminSettings: { import: path.join(__dirname, 'src', 'admin-settings.js'), filename: 'admin-settings.js' },
}

// this enables eslint and stylelint during compilation
webpackConfig.plugins.push(
	new DiagnosticsPlugin({
      	checks: [
        	{ use: "eslint", files: "src", extensions: ["js"] },
        	{ use: "stylelint", files: "css", extensions: ["css"] },
      	],
    }),
)

module.exports = webpackConfig
