<?php
use app\controllers\HomeController;

Flight::route('GET /', [HomeController::class, 'index']);