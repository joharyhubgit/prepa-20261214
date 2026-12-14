<?php
namespace app\controllers;

use Flight;

class HomeController
{
    public function index(): void
    {
        try {
            Flight::render('home', ['titre' => 'Accueil']);
        } catch (\Exception $e) {
            echo 'Erreur : ' . $e->getMessage();
        }
    }
}