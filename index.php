<?php
   require_once __DIR__ . "/config/database.php";
   require_once __DIR__ . "/function.php";
?>
<!DOCTYPE html>
<html>

<head>
   <title>Shopping Cart</title>
   <meta charset="utf-8">
   <meta name="viewport" content="width=device-width, initial-scale=1">
   <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" type="text/css" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
   <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.11.2/css/all.css" rel="stylesheet" type="text/css" />
   <link href="assets/style/style.css" rel="stylesheet" type="text/css">
</head>

<body>
   <section>
      <div class="container">
         <h2 class="px-5 p-2">My shopping cart</h2>
         <div class="cart">
            <div class="col-md-12 col-lg-10 mx-auto">
               <?php
                  $meals = getAllMeal();
                  foreach($meals as $meal) :
               ?>
               <div class="cart-item">
                  <div class="row">
                     <div class="col-md-7 center-item">
                        <img src="./assets/img/<?= $meal['pic'] ?>" alt="<?= $meal['nama'] ?>">
                        <h5><?= $meal['nama'] ?></h5>
                        <span><?= $meal['harga'] ?></span>
                     </div>

                     <div class="col-md-5 center-item">
                        <div class="input-group number-spinner">
                           <button id="phone-minus" class="btn btn-default"><i class="fas fa-minus"></i></button>
                           <input id="phone-number" type="number" min="0" class="form-control text-center" value="0">
                           <button id="phone-plus" class="btn btn-default"><i class="fas fa-plus"></i></button>
                        </div>
                        <h5>$ <span id="phone-total">0</span> </h5>

                     </div>
                  </div>
               </div>
               <?php endforeach ?>
<!-- 
               <div class="cart-item">
                  <div class="row">
                     <div class="col-md-7 center-item mx-auto">
                        <img src="assets/img/Food-Social-Media-Banner-17.jpg" alt="">
                        <h5>italian dish</h5>
                        <span>30.000</span>
                     </div>
                     <div class="col-md-5 center-item">
                        <div class="input-group number-spinner">
                           <button id="case-minus" class="btn btn-default"><i class="fas fa-minus"></i></button>
                           <input id="case-number" type="number" min="0" class="form-control text-center" value="0">
                           <button id="case-plus" class="btn btn-default"><i class="fas fa-plus"></i></button>

                        </div>
                        <h5>$ <span id="case-total">0</span> </h5>

                     </div>
                  </div>
               </div>

               <div class="cart-item">
                  <div class="row">
                     <div class="col-md-7 center-item mx-auto">
                        <img src="assets/img/7c666d0a06d155f9ace663df5d98cbc6.jpg" alt="">
                        <h5>orange juice</h5>
                        <span>30.000</span>
                     </div>
                     <div class="col-md-5 center-item">
                        <div class="input-group number-spinner">
                           <button id="case1-minus" class="btn btn-default"><i class="fas fa-minus"></i></button>
                           <input id="case1-number" type="number" min="0" class="form-control text-center" value="0">
                           <button id="case1-plus" class="btn btn-default"><i class="fas fa-plus"></i></button>

                        </div>
                        <h5>$ <span id="case1-total">0</span> </h5>

                     </div>
                  </div>
               </div>

               <div class="cart-item">
                  <div class="row">
                     <div class="col-md-7 center-item mx-auto">
                        <img src="assets/img/8708839.jpg" alt="">
                        <h5>chocolate juice</h5>
                        <span>30.000</span>
                     </div>
                     <div class="col-md-5 center-item">
                        <div class="input-group number-spinner">
                           <button id="case2-minus" class="btn btn-default"><i class="fas fa-minus"></i></button>
                           <input id="case2-number" type="number" min="0" class="form-control text-center" value="0">
                           <button id="case2-plus" class="btn btn-default"><i class="fas fa-plus"></i></button>

                        </div>
                        <h5>$ <span id="case2-total">0</span> </h5>

                     </div>
                  </div>
               </div> -->

               <div class="cart-item">
                  <div class="row g-2">

                     <div class="col-6">
                        <h5>Subtotal: </h5>
                        <!-- <h5>Tax:</h5> -->
                        <h5>Total:</h5>
                     </div>

                     <div class="col-6 status">
                        <h5>$<span id="sub-total">0</span></h5>
                        <!-- <h5>$<span id="tax-amount">0</span></h5> -->
                        <h5>$<span id="total-price">0</span></h5>
                     </div>

                  </div>
               </div>
               <div class="col-md-12 pt-4 pb-4">
                  <button type="button" class="btn btn-success check-out">Check Out</button>
               </div>
            </div>
         </div>
      </div>
   </section>
   <script src="./assets/js/app.js"></script>
</body>

</html>