<?php
require __DIR__ . '/../vendor/autoload.php';

try {
    $config = require __DIR__ . '/../app/config/config.php';

    Flight::set('flight.views.path', __DIR__ . '/../app/views');
    Flight::register('db', \PDO::class, [
        "mysql:host={$config['db']['host']};dbname={$config['db']['name']};charset=utf8mb4",
        $config['db']['user'],
        $config['db']['pass'],
    ]);

    require __DIR__ . '/../app/config/routes.php';

    Flight::start();
} catch (Exception $e) {
    echo 'Erreur : ' . $e->getMessage();
}