<?php
require_once 'php/authentication.php';
require_once 'php/autoload.php';

use App\AdminUser;

$users = AdminUser::getAllUsers();
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8" />
    <link rel="shortcut icon" href="../favicon.png" />
    <title>Users</title>

    <link rel="stylesheet" href="../css/general.css" />
    <link rel="stylesheet" href="css/admin.css" />
    <link rel="stylesheet" href="css/table.css" />
    <link rel="stylesheet" href="css/form.css" />

    <script src="js/jquery/jquery-3.3.1.min.js"></script>
    <script src="js/modal.js"></script>
</head>

<body>
    <!-- Header -->
    <?php include('common/header.php') ?>

    <div id="main-container">
        <!-- Aside -->
        <?php include('common/aside.php') ?>

        <section>
            <table class="list-table">
                <tr>
                    <th>User ID</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Address</th>
                    <th>Phone Number</th>
                    <th>Actions</th>
                </tr>
                <?php foreach ($users as $user) : ?>
                    <tr>
                        <td><?= $user['user_id'] ?></td>
                        <td><?= $user['first_name'] ?></td>
                        <td><?= $user['last_name'] ?></td>
                        <td><?= $user['email'] ?></td>
                        <td><?= $user['address'] ?? 'N/A' ?></td>
                        <td><?= $user['phone_number'] ?? 'N/A' ?></td>
                        <td class="list-table-action">
                            <!-- Add your actions here -->
                            <!-- Example: View user details -->
                            <button title="Delete" data-id="<?= $user['user_id'] ?>" data-name="User: <?= $user['user_id'] ?>" class="delete-user styled-btn sb-red">
						    <img src="img/actions/delete.png">
							</button>

                        </td>
                    </tr>
                <?php endforeach ?>
            </table>
        </section>
    </div>

    <!-- feedback notification -->
    <?php if (isset($_GET['fn'])) : ?>
        <div id="feedback_notification" class="fn-<?= $_GET['fn'] ?>">
            <span><?= $_GET['fn_message'] ?></span>
            <button id="fn-close">X</button>
        </div>
        <script>
            document
                .getElementById('fn-close')
                .addEventListener('click', () => document
                    .getElementById('feedback_notification').remove()
                )
        </script>
    <?php endif ?>
</body>

</html>
