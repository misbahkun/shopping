<?php
// import file database.php
require_once __DIR__ . "/config/database.php";

// Function untuk mendapatkan semua data makanan
function getAllMeal() {
   // membuat koneksi ke mysql
   $conn = Database::getConnection();
   // sql select ke table tbmeal
   $sql = "SELECT * FROM tbmeal";
   // query
   $statement =  $conn->query($sql);
   // untuk menampung semua data makanan
   $meals = [];
   // perulangan masing2 item makanan
   while ($row = $statement->fetch()) {
      $meal = [
         "id" => $row["idmeal"],
         "nama" => $row["fnama"],
         "harga" => $row["fharga"],
         "create_at" => $row["fcreatetime"],
         "update_at" => $row["fmodiftime"],
         "category" => $row["fcategory"],
         "description" => $row["fdescription"],
         "modal" => $row["fmodal"],
         "aktif" => $row["faktif"],
         "pic" => $row["fpic"],
      ];
      // masukan masing2 item ke array
      $meals[] = $meal;
   }

   return $meals;
}