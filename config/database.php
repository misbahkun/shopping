<?php

class Database
{
   private static ?PDO $connection = null;

   public static function getConnection(): ?PDO
   {
      $host = 'localhost';
      $port = 3306;
      $database = 'shopping';
      $username = 'root';
      $password = '';

      if (self::$connection == null) {
            self::$connection = new PDO("mysql:host=$host:$port;dbname=$database", $username, $password);
      }

      return self::$connection;
   }
}