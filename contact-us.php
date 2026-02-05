<!DOCTYPE html>
<html lang="fr">

<head>
	<meta charset="utf-8" />
	<meta name="viewport" content="width=device-width, initial-scale=1.0" />
	<link rel="shortcut icon" href="favicon.png" />
	<title>Contact Us</title>
	<link rel="stylesheet" href="css/general.css" />
	<link rel="stylesheet" href="css/form.css" />
</head>

<body style="background-image: url('img/contact-us-form-background.jpg');">
	<!-- Header -->
	<?php include('common/header.php') ?>

	<div id="main-container">
		<div class="form-container contact-us-form-container">
			<div class="form-header">
				<img src="img/contact-us.png" alt="image error" />
				<h2>Contact Us</h2>
			</div>

			<form action="index.php">
				<div id="sections-container">
					<div class="section">

						<?php
						if (isset($_SESSION['user']->id)) {
							require 'config/db_config.php';
							$result = $sql->query("SELECT `first_name`, `last_name`, `email`, `phone_number` FROM `user` WHERE `user_id` =" . $_SESSION['user']->id) or die($sql->error);

							$data = mysqli_fetch_row($result);
							echo
								'
                <input name="nom_complet" value="' . $data[0] . ' ' . $data[1] . '" type="text" placeholder="Complete Name" disabled />
                <input name="email" value="' . $data[2] . '" type="email" placeholder="Email" disabled />
                ';
							if ($data[3] != '')
								echo '<input name="phone_number" value="' . $data[3] . '" type="text" placeholder="Phone Number" disabled />';
							else
								echo '<input name="phone_number" type="text" placeholder="Phone Number" />';
						} else echo
							'
              <input name="nom_complet" type="text" placeholder="Complete Name" required />
              <input name="email" type="email" placeholder="Email" required />
              <input name="phone_number" type="text" placeholder="Phone Number" />
              ';
						?>

						<input type="text" placeholder="Subject (ex: Shipping)" required />
					</div>
					<div class="splitter"></div>
					<div class="section">
						<p>
							The field below is your way to tell us about your
							concerns. <br /><br />
							To this end, we will endeavor to provide you with an answer within 48 hours.
							Maximum. <br /><br />
							We will also invite you to visit our help section
							so as not to miss any possible concerns.
						</p>
					</div>
				</div>
				<textarea name="message" rows="8" cols="80" form="contactform" placeholder="Write here ..." required></textarea>
				<button type="submit">
					<img src="img/send.png" alt="image error" />
					<span>Send</span>
				</button>
			</form>
		</div>
	</div>

	<footer></footer>
</body>

</html>
