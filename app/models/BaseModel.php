<?php
namespace App\models;

use Flight;
use PDO;

class BaseModel
{
    protected function db(): PDO
    {
        return Flight::db();
    }

    public function versionServeur(): string
    {
        return $this->db()->query('SELECT sqlite_version()')->fetchColumn();
    }
}
