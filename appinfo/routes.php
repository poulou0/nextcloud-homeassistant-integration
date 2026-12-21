<?php

declare(strict_types=1);

/**
 * Create your routes in here. The name is the lowercase name of the controller
 * without the controller part, the stuff after the hash is the method.
 * e.g. page#index -> OCA\HassIntegration\Controller\PageController->index()
 *
 * The controller class has to be registered in the application.php file since
 * it's instantiated in there
 */
return [
	'routes' => [
		['name' => 'hassIntegration#templatePost', 'url' => '/template', 'verb' => 'POST'],
		['name' => 'hassIntegration#togglePost', 'url' => '/toggle', 'verb' => 'POST'],
		['name' => 'hassIntegration#runScriptPost', 'url' => '/run_script', 'verb' => 'POST'],
	],
];
