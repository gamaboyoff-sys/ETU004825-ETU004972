<?php
use App\controllers\AccueilController;

Flight::route('GET /', [AccueilController::class, 'index']);
