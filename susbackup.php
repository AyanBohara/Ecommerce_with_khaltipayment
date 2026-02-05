<?php
require_once 'php/autoload.php';
session_start();
if (!isset($_SESSION['user']->id)) header('location: ./');

?>

<!DOCTYPE html>
<html lang="fr">

<head>
	<meta charset="utf-8" />
	<meta name="viewport" content="width=device-width, initial-scale=1.0" />
	<link rel="shortcut icon" href="favicon.png" />
	<title>Checkout</title>
	<link rel="stylesheet" href="css/general.css" />
	<link rel="stylesheet" href="css/checkout.css">
	<link rel="stylesheet" href="css/header.css" />
	<link rel="stylesheet" href="css/form.css" />
	<script src="https://khalti.s3.ap-south-1.amazonaws.com/KPG/dist/2020.12.17.0.0.0/khalti-checkout.iffe.js"></script>
	<script src="js/jquery/jquery-3.3.1.min.js"></script>
	<script src="js/cart.js"></script>
	<!-- <script>
		
		// $(function() {
		// 	var currentTab = 'cart-checkout';

		// 	$('.nav-button').click(function() {
		// 		nextTab = $(this).attr('val');

		// 		if ($(this).attr('multiNav') == '1')
		// 			nextTab += '-' + $('input[name="payment_cb"]:checked').attr('value');

		// 		$('#' + currentTab).slideUp('medium', function() {
		// 			$('#' + nextTab).slideDown('medium');
		// 		});

		// 		currentTab = nextTab;
		// 	});
		// });
	</script> -->
</head>

<body style="background-image: url('img/checkout-form-background.jpg');">

	<div id="main-container">
		<div class="form-container">
			<div class="form-header">
				<img src="img/payment.png" alt="image error" />
				<h2>Checkout</h2>
			</div>
			<div id="cart-checkout">
				<h1>Cart Content</h1>

				<div id="cart-items-container"></div>
				<div id="cart-pay-section"></div>

				<button val="payment-method" class="nav-button styled-btn sb-green">Continue</button>
			</div>

			<div id="payment-method" style="display: none;">
				<h1>Payment Method</h1>

				<div class="payment-method-tab">
					<div class="payment-method-tab-check">
						<label id="payment-button" >
						<input type="radio" name="payment_cb" value="CCP" > 
						<img src="img/khalti.png" style="width:5rem" id="payment-button"> 
						<h2>Khalti</h2>
						</label>
					</div>
					<p>Pay using your Khalti account</p>
				</div>

				<div class="payment-method-tab" style="border: 0;">
					<div class="payment-method-tab-check">
						<input type="radio" name="payment_cb" value="LIV">
						<img src="img/shipping.png">
						<h2>Payment on delivery</h2>
					</div>
					<p>Pay hand-to-hand with our agent on delivery</p>
				</div>

				<div class="double-button-container">
					<button val="cart-checkout" class="nav-button styled-btn sb-red">Back</button>
					<button val="payment-method" multiNav="1" class="nav-button styled-btn sb-green">Continue</button>
				</div>
			</div>

			
			<div id="payment-method-CCP" style="display: none;">
				<form class="payment-method-form" action="php/actions/checkout.php" method="post">
					<span>Khalti payment gets handled here ...</span><br>
					<span>Shipping address</span>
					<input name="shipping_address" type="text" value="<?= $_SESSION['user']->address ?>" minlength="5" required>

					<div class="double-button-container">
						<button type="button" val="payment-method" class="nav-button styled-btn sb-red">Back</button>
						<button type="submit" name="payment_method" value="Khalti" class="styled-btn sb-green">Continue</button>
					</div>

					<div class="notice-div">
						Payment gets handled here.<br><br>
						This is just a demo site don't enter any real data,
						the payment will succeed no mater the input<br><br>
						This site was made by<br> <a href="a" target="_blank">Ayan Bohara</a>
					</div>
				</form>
			</div>


			<div id="payment-method-LIV" style="display: none;">


				<form class="payment-method-form" action="php/actions/checkout.php" method="post">
					<span>Shipping address</span>
					<input name="shipping_address" type="text" value="<?= $_SESSION['user']->address ?>" minlength="5" required>

					<div class="double-button-container">
						<button type="button" val="payment-method" class="nav-button styled-btn sb-red">Back</button>
						<button type="submit" name="payment_method" value="on_delivery" class="styled-btn sb-green">Continue</button>
					</div>

					<div class="notice-div">
						Payment gets handled here.<br><br>
						This is just a demo site don't enter any real data,
						the payment will succeed no mater the input<br><br>
						This site was made by<br> <a href="" target="_blank">Ayan Bohara</a>
					</div>
				</form>
			</div>

			<div id="payment-end" style="display: none;">
				<h2>Payment Success </h2>
				<br>
				<a href="index.php"><button style="width: 100%" class="nav-button styled-btn">Back to store</button></a>
			</div>
			<span id="switch_span"><a href="index.php">Go back to store</a></span>
		</div>
	</div>

	<footer></footer>
	
	<!-- <script>
		 document.addEventListener("DOMContentLoaded", function () {
                    // Parse total amount from cart-pay-section
                    var totalAmountText = document.getElementById("cart-pay-section").innerText.trim();
					// var totalAmount = parseFloat(totalAmountText.split(' ')[3]);
			 var totalAmount = parseFloat(totalAmountText.replace(/[^\d.]/g, ''));
		var config = {
            // replace the publicKey with yours
            "publicKey": "test_public_key_152d980da8604bbab443209b7f63c2ef",
            "productIdentity": "1234567890",
            "productName": "Dragon",
            "productUrl": "http://localhost/colom/index.php",
            "paymentPreference": [
                "KHALTI",
                "EBANKING",
                "MOBILE_BANKING",
                "CONNECT_IPS",
                "SCT",
                ],
            "eventHandler": {
                onSuccess (payload) {
                    // hit merchant api for initiating verfication
                    console.log(payload);
					alert("Payment-Sucessful")
                },
                onError (error) {
					console.log(error);
					
                },
                onClose () {
                    console.log('widget is closing');
                }
            }
        };

        var checkout = new KhaltiCheckout(config);
        var btn = document.getElementById("payment-button");
        btn.onclick = function () {
            // minimum transaction amount must be 10, i.e 1000 in paisa.
            // checkout.show({amount: Totalprice});
            // checkout.show({amount: 1000});
			checkout.show({ amount: totalAmount });
        }})
		// Add event listeners for buttons in navbar
		// document.querySelectorAll(".nav-button").forEach((el) => el
		// .addEventListener("click", (e) => switchPage(e)));
		// // Show initial page and hide others
		// showPage("shipping");
		// });
    </script> -->
	<!-- <script>
    document.addEventListener("DOMContentLoaded", function () {
        function getNumericValue(text) {
            return parseFloat(text.replace(/[^\d.]/g, ''));
        }

        // Wait for the cart-pay-section to be populated
        var cartPaySection = document.getElementById("cart-pay-section");
        if (cartPaySection) {
            var observer = new MutationObserver(function (mutations) {
                mutations.forEach(function (mutation) {
                    var totalAmountText = mutation.target.innerText.trim();
                    var totalAmount = getNumericValue(totalAmountText);

                    var config = {
                         // replace the publicKey with yours
            "publicKey": "test_public_key_152d980da8604bbab443209b7f63c2ef",
            "productIdentity": "1234567890",
            "productName": "Dragon",
            "productUrl": "http://localhost/colom/index.php",
            "paymentPreference": [
                "KHALTI",
                "EBANKING",
                "MOBILE_BANKING",
                "CONNECT_IPS",
                "SCT",
                ],
            "eventHandler": {
                onSuccess (payload) {
                    // hit merchant api for initiating verfication
                    console.log(payload);
					alert("Payment-Sucessful")
                },
                onError (error) {
					console.log(error);
					
                },
                onClose () {
                    console.log('widget is closing');
                }
			}
                    };

                    var checkout = new KhaltiCheckout(config);
                    var btn = document.getElementById("payment-button");

                    btn.onclick = function () {
                        checkout.show({ amount: totalAmount });
                    };
                });
            });

            // Start observing changes to the cart-pay-section
            observer.observe(cartPaySection, { childList: true, subtree: true });
        }
    });
</script> -->

<script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>

<script>
	$(function() {
			var currentTab = 'cart-checkout';

			$('.nav-button').click(function() {
				nextTab = $(this).attr('val');

				if ($(this).attr('multiNav') == '1')
					nextTab += '-' + $('input[name="payment_cb"]:checked').attr('value');

				$('#' + currentTab).slideUp('medium', function() {
					$('#' + nextTab).slideDown('medium');
				});

				currentTab = nextTab;
			});
		});
	function item(){
		let itemname= $("cart-items-container");
		
	}
	console.log("item" +item());
    function getNumericValue(text) {
        return parseFloat(text.replace(/[^\d.]/g, ''));
    }

    function updateKhaltiButton() {
        var totalAmountText = $("#cart-pay-section").text().trim();
		// console.log(totalAmountText);
		// console.log(itemName);
		
        var totalAmount = getNumericValue(totalAmountText);
	
// Function to extract numeric value after "Total price" from a string
function getNumericValueAfterTotalPrice(text) {
    var match = text.match(/Total price\s*:\s*(\d+)\s*Rs/);
    return match ? parseInt(match[1]) : null;
}

// Get the total amount text from the cart-pay-section
var totalAmountText = $("#cart-pay-section").text().trim();

// Extract numeric value after "Total price"
var numericValueAfterTotalPrice = getNumericValueAfterTotalPrice(totalAmountText);

// Log the extracted value
console.log("Numeric Value After Total Price:", numericValueAfterTotalPrice);
var integerValueAfterTotalPrice = parseInt(numericValueAfterTotalPrice);

		// console.log(totalAmount);
            var config = {
                // ... (your existing config)
				"publicKey": "test_public_key_152d980da8604bbab443209b7f63c2ef",
            "productIdentity": "1234567890",
            "productName": "Dragon",
            "productUrl": "http://localhost/colom/index.php",
            "paymentPreference": [
                "KHALTI",
                "EBANKING",
                "MOBILE_BANKING",
                "CONNECT_IPS",
                "SCT",
                ],
            "eventHandler": {
                onSuccess (payload) {
                    // hit merchant api for initiating verfication
                    console.log(payload);
					
					// checkout_thankyou
					// swal("Payment Successful", "", "success");4
					// var idx=payload.idx;
					// var token = payload.token;
					//window.location.href = 'sus.php?=idx'+'&token=' + token +"&id=" + id;
					
                },
                onError (error) {
					console.log(error);
					
                },
                onClose () {

                    console.log('widget is closing');
					$("#payment-form").submit();
                }
			}
            };

            var checkout = new KhaltiCheckout(config);
            var btn = $("#payment-button");

            btn.click(function () {
                checkout.show({ amount: integerValueAfterTotalPrice*100 });
            });
        }
    

    $(document).ready(function () {
        // Initial update
        // updateKhaltiButton();

         // Additional updates if the content changes dynamically
        $(document).on('DOMSubtreeModified', "#cart-pay-section", function () {
             updateKhaltiButton();
         });
     });
</script>



</body>

</html>






<?php
require_once 'php/autoload.php';
session_start();
if (!isset($_SESSION['user']->id)) header('location: ./');

?>

<!DOCTYPE html>
<html lang="fr">

<head>
	<meta charset="utf-8" />
	<meta name="viewport" content="width=device-width, initial-scale=1.0" />
	<link rel="shortcut icon" href="favicon.png" />
	<title>Checkout</title>
	<link rel="stylesheet" href="css/general.css" />
	<link rel="stylesheet" href="css/checkout.css">
	<link rel="stylesheet" href="css/header.css" />
	<link rel="stylesheet" href="css/form.css" />
	<script src="https://khalti.s3.ap-south-1.amazonaws.com/KPG/dist/2020.12.17.0.0.0/khalti-checkout.iffe.js"></script>
	<script src="js/jquery/jquery-3.3.1.min.js"></script>
	<script src="js/cart.js"></script>
	<!-- <script>
		
		// $(function() {
		// 	var currentTab = 'cart-checkout';

		// 	$('.nav-button').click(function() {
		// 		nextTab = $(this).attr('val');

		// 		if ($(this).attr('multiNav') == '1')
		// 			nextTab += '-' + $('input[name="payment_cb"]:checked').attr('value');

		// 		$('#' + currentTab).slideUp('medium', function() {
		// 			$('#' + nextTab).slideDown('medium');
		// 		});

		// 		currentTab = nextTab;
		// 	});
		// });
	</script> -->
</head>

<body style="background-image: url('img/checkout-form-background.jpg');">

	<div id="main-container">
		<div class="form-container">
			<div class="form-header">
				<img src="img/payment.png" alt="image error" />
				<h2>Checkout</h2>
			</div>
			<div id="cart-checkout">
				<h1>Cart Content</h1>

				<div id="cart-items-container"></div>
				<div id="cart-pay-section"></div>

				<button val="payment-method" class="nav-button styled-btn sb-green">Continue</button>
			</div>

			<div id="payment-method" style="display: none;">
				<h1>Payment Method</h1>

				<!-- <div class="payment-method-tab">
					<div class="payment-method-tab-check">
						<label id="payment-button" >
						<input type="radio" name="payment_cb" value="CCP" > 
						<img src="img/khalti.png" style="width:5rem" id="payment-button"> 
						<h2>Khalti</h2>
						</label>
					</div>
					<p>Pay using your Khalti account</p>
				</div> -->
				<div class="payment-method-tab" style="border: 0;">
                <div class="payment-method-tab-check">
                    <!-- Change type from "radio" to "button" -->
                    <button class="payment-cb-button" data-value="Khalti" id="payment-button">
                        <img src="img/khalti.png" style="width:5rem">
                        <h2>Khalti</h2>
                    </button>
                </div>
                <p>Pay using your Khalti account</p>
            </div>

				<!-- <div class="payment-method-tab" style="border: 0;">
					<div class="payment-method-tab-check">
						<input type="radio" name="payment_cb" value="LIV">
						<img src="img/shipping.png">
						<h2>Payment on delivery</h2>
					</div>
					<p>Pay hand-to-hand with our agent on delivery</p>
				</div> -->
				<div class="payment-method-tab" style="border: 0;">
                <div class="payment-method-tab-check">
                    <!-- Change type from "radio" to "button" -->
                    <button class="payment-cb-button" data-value="LIV">
                        <img src="img/shipping.png">
                        <h2>Payment on delivery</h2>
                    </button>
                </div>
                <p>Pay hand-to-hand with our agent on delivery</p>
            </div>



				<div class="double-button-container">
					<button val="cart-checkout" class="nav-button styled-btn sb-red">Back</button>
					<button val="payment-method" multiNav="1" class="nav-button styled-btn sb-green">Continue</button>
				</div>
			</div>

			
			<div id="payment-method-CCP" style="display: none;">
				<form class="payment-method-form" action="php/actions/checkout.php" method="post">
					<span>Khalti payment gets handled here ...</span><br>
					<span>Shipping address</span>
					<input name="shipping_address" type="text" value="<?= $_SESSION['user']->address ?>" minlength="5" required>

					<div class="double-button-container">
						<button type="button" val="payment-method" class="nav-button styled-btn sb-red">Back</button>
						<button type="submit" name="payment_method" value="Khalti" class="styled-btn sb-green">Continue</button>
					</div>

					<div class="notice-div">
						Payment gets handled here.<br><br>
						This is just a demo site don't enter any real data,
						the payment will succeed no mater the input<br><br>
						This site was made by<br> <a href="a" target="_blank">Ayan Bohara</a>
					</div>
				</form>
			</div>


			
			<div id="payment-method-LIV" style="display: none;">


				<form class="payment-method-form" action="php/actions/checkout.php" method="post">
					<span>Shipping address</span>
					<input name="shipping_address" type="text" value="<?= $_SESSION['user']->address ?>" minlength="5" required>

					<div class="double-button-container">
						<button type="button" val="payment-method" class="nav-button styled-btn sb-red">Back</button>
						<button type="submit" name="payment_method" value="on_delivery" class="styled-btn sb-green">Continue</button>
					</div>

					<div class="notice-div">
						Payment gets handled here.<br><br>
						This is just a demo site don't enter any real data,
						the payment will succeed no mater the input<br><br>
						This site was made by<br> <a href="" target="_blank">Ayan Bohara</a>
					</div>
				</form>
			</div>

			<div id="payment-end" style="display: none;">
				<h2>Payment Success </h2>
				<br>
				<a href="index.php"><button style="width: 100%" class="nav-button styled-btn">Back to store</button></a>
			</div>
			<span id="switch_span"><a href="index.php">Go back to store</a></span>
		</div>
	</div>

	<footer></footer>
	

<script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>

<script>
	 $(function () {
            var currentTab = 'cart-checkout';

            $('.nav-button').click(function () {
                var nextTab = $(this).attr('val');

                if ($(this).attr('multiNav') == '1') {
                    nextTab += '-' + $('.payment-cb-button.active').data('value');
                }

                $('#' + currentTab).slideUp('medium', function () {
                    $('#' + nextTab).slideDown('medium');
                });

                currentTab = nextTab;
            });

            // Add click event for the payment button
            $('.payment-cb-button').click(function () {
                // Remove the 'active' class from other payment buttons
                $('.payment-cb-button').removeClass('active');

                // Add the 'active' class to the clicked button
                $(this).addClass('active');

                // If Cash in Delivery button is clicked, directly open the next tab
                if ($(this).data('value') === 'LIV') {
                    var nextTab = 'payment-method-LIV';
                    $('#' + currentTab).slideUp('medium', function () {
                        $('#' + nextTab).slideDown('medium');
                    });

                    currentTab = nextTab;
                }
            });
        });



	function item(){
		let itemname= $("cart-items-container");
		
	}
	console.log("item" +item());
    function getNumericValue(text) {
        return parseFloat(text.replace(/[^\d.]/g, ''));
    }

    function updateKhaltiButton() {
        var totalAmountText = $("#cart-pay-section").text().trim();
		// console.log(totalAmountText);
		// console.log(itemName);
		
        var totalAmount = getNumericValue(totalAmountText);
	
// Function to extract numeric value after "Total price" from a string
function getNumericValueAfterTotalPrice(text) {
    var match = text.match(/Total price\s*:\s*(\d+)\s*Rs/);
    return match ? parseInt(match[1]) : null;
}

// Get the total amount text from the cart-pay-section
var totalAmountText = $("#cart-pay-section").text().trim();

// Extract numeric value after "Total price"
var numericValueAfterTotalPrice = getNumericValueAfterTotalPrice(totalAmountText);

// Log the extracted value
console.log("Numeric Value After Total Price:", numericValueAfterTotalPrice);
var integerValueAfterTotalPrice = parseInt(numericValueAfterTotalPrice);

		// console.log(totalAmount);
            var config = {
                // ... (your existing config)
				"publicKey": "test_public_key_152d980da8604bbab443209b7f63c2ef",
            "productIdentity": "1234567890",
            "productName": "Dragon",
            "productUrl": "http://localhost/colom/index.php",
            "paymentPreference": [
                "KHALTI",
                "EBANKING",
                "MOBILE_BANKING",
                "CONNECT_IPS",
                "SCT",
                ],
            "eventHandler": {
                onSuccess (payload) {
                    // hit merchant api for initiating verfication
                    console.log(payload);
					
					var nextTab;
    if ($('.payment-cb-button.active').data('value') === 'CCP') {
        nextTab = 'payment-method-CCP';
    } else if ($('.payment-cb-button.active').data('value') === 'LIV') {
        nextTab = 'payment-method-LIV';
    }

    // Hide the current tab and show the next tab directly
    $('#' + currentTab).css('display', 'none');
    $('#' + nextTab).css('display', 'block');

    // Optionally, you can update the 'currentTab' variable if needed
    //currentTab = nextTab;
				
                  
					
                },
                onError (error) {
					console.log(error);
					
                },
                onClose () {

                    console.log('widget is closing');
					$("#payment-form").submit();
					  
                }
			}
            };

            var checkout = new KhaltiCheckout(config);
            var btn = $("#payment-button");

            btn.click(function () {
                checkout.show({ amount: integerValueAfterTotalPrice*100 });
            });
        }
    

    $(document).ready(function () {
        // Initial update
        // updateKhaltiButton();

         // Additional updates if the content changes dynamically
        $(document).on('DOMSubtreeModified', "#cart-pay-section", function () {
             updateKhaltiButton();
         });
     });
</script>



</body>

</html>