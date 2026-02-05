<?php

// Check if both 'idx' and 'id' are set in the URL
if(isset($_GET['idx'])) {
    $idx = $_GET['idx'];
    $id = $_GET['id'];
    $status = "Paid";

    // Assuming $con is your database connection
    $updateQuery = "UPDATE `tblenquiry` SET `idx` = ?, `pay_status` = ? WHERE `ID` = ?";
    $stmt = mysqli_prepare($con, $updateQuery);

    // Bind parameters
    mysqli_stmt_bind_param($stmt, "sss", $idx, $status, $id);

    // Execute the statement
    $success = mysqli_stmt_execute($stmt);

    // Check if the update was successful
    if ($success) {
        // echo '<script>window.location.href="checkout.php"</script>';
    } else {
        echo 'hello';
        // echo '<script>window.location.href="payment_failed.php"</script>';
    }

    // Close the statement
} 
?>