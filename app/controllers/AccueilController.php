<?php
namespace App\controllers;

use App\models\BaseModel;
use Flight;
use PDOException;

class AccueilController
{
    public static function index(): void
    {
        try {
            $message = 'Connexion réussie, SQLite ' . (new BaseModel())->versionServeur();
        } catch (PDOException $e) {
            error_log($e->getMessage());
            $message = 'Connexion à la base impossible (vérifier l\'extension pdo_sqlite)';
        }
        Flight::render('accueil', ['message' => $message]);
    }
}
