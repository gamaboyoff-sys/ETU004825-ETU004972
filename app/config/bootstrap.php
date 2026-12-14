<?php
require __DIR__ . '/../../vendor/autoload.php';

$config = require __DIR__ . '/config.php';

Flight::set('flight.views.path', __DIR__ . '/../views');

// Connexion unique, accessible avec Flight::db()
Flight::register('db', PDO::class, [$config['dsn']], function (PDO $db) {
    $db->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $db->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    $db->exec('PRAGMA foreign_keys = ON');
});

require __DIR__ . '/routes.php';
