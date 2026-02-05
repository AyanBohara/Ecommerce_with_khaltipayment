<?php


// session_start();

require_once('initialize.php');
require_once('classes/DBConnection.php');
require_once('classes/SystemSettings.php');
$db = new DBConnection;
$conn = $db->conn;

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}

// $user_id = $_SESSION['user_id'];



?>

<!DOCTYPE html>
<html lang="en">
<head>
   <meta charset="UTF-8">
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1.0">
   <title>orders</title>

   <!-- font awesome cdn link  -->
   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

   
   <link href="../assets/css/order.css" rel="stylesheet" />
   


</head>
<style>
table {
  border-collapse: collapse;
  border-spacing: 0;
  width: 100%;
  border: 1px solid #ddd;
}

th, td {
  text-align: left;
  padding: 8px;
}

tr:nth-child(even){background-color: #f2f2f2}
</style>

<body>
   




  

   <div class="box-container">

    

      <div class="box">
         <table>
            <thead >
               <tr>
               <th>ID</th>
               <th>Name</th>
               <th>Email</th>
               <th>Address</th>
               <th>Order-Details</th>
               <th>Amount</th>
              
            </tr>
           
            </thead>
            <tbody>
            <?php
$select_orders = mysqli_query($conn, "SELECT * FROM `orders`");

if (mysqli_num_rows($select_orders) > 0) {
    while ($fetch_orders = mysqli_fetch_assoc($select_orders)) {
?>
        <tr>
            <td><?php echo $fetch_orders['id']; ?></td>
             <td><?php echo $fetch_orders['ref_code']; ?></td> 
            <td><?php echo $fetch_orders['delivery_address']; ?></td> 
            <td><?php echo $fetch_orders['payment_method']; ?></td> 
            <td><?php echo $fetch_orders['order_type']; ?></td> 
            <td><?php echo $fetch_orders['amount']; ?></td> 
           
        </tr>

<?php
    }
} else {
    echo '<p class="empty">no orders placed yet!</p>';
}
?>
 
               
                 
               
               
               
            
         
            <!-- <tr>
               <td>1</td>
               <td>2</td>
               <td>3</td>
               <td>4</td>
               <td>5</td>
            </tr>
            <tr>
               <td>1</td>
               <td>2</td>
               <td>3</td>
               <td>4</td>
               <td>5</td>
            </tr>
            <tr>
               <td>1</td>
               <td>2</td>
               <td>3</td>
               <td>4</td>
               <td>5</td>
            </tr>
            <tr>
               <td>1</td>
               <td>2</td>
               <td>3</td>
               <td>4</td>
               <td>5</td> -->
            </tr>
            </tbody>
         </table>
         </div>
    
      
   </div>
      