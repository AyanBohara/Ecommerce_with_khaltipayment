<?php
require_once  'php/autoload.php';

use App\Article;

$Articles = Article::make();
?>

<!DOCTYPE html>
<html lang="en">

<head>
	<meta charset="utf-8" />
	<meta name="viewport" content="width=device-width, initial-scale=1.0" />
	<link rel="shortcut icon" href="favicon.png" />
	<title>SucessPage</title>

	<link rel="stylesheet" href="css/general.css" />
	<link rel="stylesheet" href="css/aside.css">
	<link rel="stylesheet" href="css/footer.css">
	<link rel="stylesheet" href="css/index.css" />

	<script src="js/index.js"></script>
	<script defer src="js/big_slideshow.js"></script>
</head>
<style>
    body {
    margin: 0;
    padding: 0;
    font-family: 'Arial', sans-serif;
    background-color: #f4f4f4;
}

.success-container {
    text-align: center;
    margin: 100px auto;
    padding: 20px;
    background-color: #ffffff;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    max-width: 400px;
}

h1 {
    color: #2ecc71; /* Green color for success */
}

p {
    color: #333;
    margin-bottom: 15px;
}

</style>
<body>
<?php include('common/header.php') ?>
    <div class="success-container">
        <h1>Success!</h1>
        <p>Your action was completed successfully.</p>
        <p>Check orders!!</p>
      <!-- <button class="review-write-submit styled-btn"><a href="orders.php">Orders</a> </button>  -->
      <button class="review-write-submit styled-btn" style="display: block; margin: auto;">
  <a href="orders.php" style="text-decoration: none; color: inherit; display: block;">Orders</a>
</button>
<br>
        <p>Thank you for choosing our service.</p>
    </div>

</body>
<?php include('common/footer.php') ?>
</html>