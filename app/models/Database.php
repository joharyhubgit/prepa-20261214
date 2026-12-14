<?php
namespace app\models;

use PDO;
use PDOException;

class Database
{
    public static function connect(array $c): PDO
    {
        try {
            return new PDO(
                "mysql:host={$c['host']};dbname={$c['name']};charset=utf8mb4",
                $c['user'],
                $c['pass'],
                [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]
            );
        } catch (PDOException $e) {
            die('Erreur BD : ' . $e->getMessage());
        }
    }
}