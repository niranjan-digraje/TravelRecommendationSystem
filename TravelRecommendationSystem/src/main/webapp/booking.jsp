<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Book Your Dream Trip</title>


<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">


<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">



<style>
body {
	background: linear-gradient(135deg, #eaf4ff, #ffffff);
	font-family: 'Segoe UI', sans-serif;
}

/* Navbar */
.navbar {
	background: linear-gradient(90deg, #0062ff, #00c6ff);
	padding: 15px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, .2);
}

.navbar-brand {
	color: white !important;
	font-size: 28px;
	font-weight: 800;
}

/* Main Card */
.booking-card {
	background: rgba(255, 255, 255, .9);
	backdrop-filter: blur(10px);
	padding: 35px;
	border-radius: 25px;
	box-shadow: 0 15px 40px rgba(0, 0, 0, .15);
}

/* Image */
.image-box {
	position: relative;
}

.destination-img {
	width: 100%;
	height: 560px;
	object-fit: cover;
	border-radius: 25px;
	box-shadow: 0 15px 35px rgba(0, 0, 0, .2);
}

.image-overlay {
	position: absolute;
	bottom: 20px;
	left: 20px;
	right: 20px;
	background: rgba(0, 0, 0, .55);
	color: white;
	padding: 20px;
	border-radius: 20px;
	backdrop-filter: blur(5px);
}

.image-overlay h2 {
	font-weight: 800;
}

/* Title */
#destinationName {
	color: #0062ff;
	font-weight: 800;
}

.price {
	font-size: 30px;
	font-weight: 800;
	color: #16a34a;
}

.description {
	color: #666;
	line-height: 1.7;
}

/* Inputs */
.form-control, .form-select {
	height: 52px;
	border-radius: 15px;
	border: 1px solid #ddd;
}

.form-control:focus, .form-select:focus {
	border-color: #0062ff;
	box-shadow: 0 0 10px rgba(0, 98, 255, .2);
}

label {
	font-weight: 600;
	margin-bottom: 8px;
}

/* Button */
.btn-book {
	background: linear-gradient(90deg, #00b09b, #96c93d);
	color: white;
	border: none;
	padding: 15px;
	border-radius: 40px;
	font-size: 18px;
	font-weight: 700;
	transition: .3s;
}

.btn-book:hover {
	transform: scale(1.04);
}

/* Booking Header */
.booking-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.info-box {
	background: #f8fbff;
	padding: 15px;
	border-radius: 15px;
	margin-bottom: 20px;
}

.info-box i {
	color: #0062ff;
	margin-right: 8px;
}

@media ( max-width :768px) {
	.destination-img {
		height: 350px;
	}
}
</style>


</head>



<body>



	<!-- Navbar -->


	<nav class="navbar">


		<div class="container">


			<a class="navbar-brand" href="recommendation.jsp"> <i
				class="fa-solid fa-plane"></i> Travel AI


			</a>


		</div>


	</nav>







	<div class="container mt-5 mb-5">


		<div class="row g-5">





			<!-- Destination Image -->


			<div class="col-lg-6">


				<div class="image-box">


					<img id="image" class="destination-img">



					<div class="image-overlay">


						<h2 id="imageName">Explore Paradise</h2>


						<p>

							<i class="fa-solid fa-location-dot"></i> Your dream destination
							awaits

						</p>


					</div>


				</div>


			</div>







			<!-- Booking Form -->


			<div class="col-lg-6">


				<div class="booking-card">



					<div class="booking-header">


						<h2 id="destinationName"></h2>


					</div>



					<h3 class="price">

						₹ <span id="price"></span>

					</h3>



					<p class="description" id="description"></p>




					<div class="info-box">

						<i class="fa-solid fa-shield-heart"></i> Secure booking & trusted
						payment

					</div>







					<div class="mb-3">


						<label> <i class="fa-solid fa-user"></i> Full Name

						</label> <input type="text" id="name" class="form-control"
							placeholder="Enter your name">


					</div>






					<div class="mb-3">


						<label> <i class="fa-solid fa-envelope"></i> Email

						</label> <input type="email" id="email" class="form-control"
							placeholder="Enter email">


					</div>






					<div class="mb-3">


						<label> <i class="fa-solid fa-phone"></i> Mobile

						</label> <input type="text" id="mobile" class="form-control"
							placeholder="Mobile number">


					</div>






					<div class="mb-3">


						<label> <i class="fa-solid fa-calendar"></i> Travel Date

						</label> <input type="date" id="travelDate" class="form-control">


					</div>






					<div class="mb-3">


						<label> <i class="fa-solid fa-users"></i> Number Of
							Persons

						</label> <input type="number" id="persons" class="form-control" value="1">


					</div>






					<div class="mb-4">


						<label> <i class="fa-solid fa-credit-card"></i> Payment
							Method

						</label> <select id="payment" class="form-select">


							<option>UPI</option>

							<option>Credit Card</option>

							<option>Debit Card</option>

							<option>Net Banking</option>

							<option>Cash</option>


						</select>


					</div>







					<button class="btn btn-book w-100" onclick="bookTrip()">



						<i class="fa-solid fa-circle-check"></i> Confirm My Booking


					</button>



				</div>


			</div>


		</div>


	</div>






	<script>
		const params = new URLSearchParams(window.location.search);

		const id = params.get("id");

		loadDestination();

		async
		function loadDestination() {

			const response = await
			fetch("http://localhost:8080/api/destination/" + id);

			const place = await
			response.json();

			document.getElementById("destinationName").innerHTML = place.destinationName;

			document.getElementById("imageName").innerHTML = place.destinationName;

			document.getElementById("price").innerHTML = place.price;

			document.getElementById("description").innerHTML = place.description;

			document.getElementById("image").src = place.image;

		}

		async
		function bookTrip() {

			let booking = {

				destinationId : id,

				name : document.getElementById("name").value,

				email : document.getElementById("email").value,

				mobile : document.getElementById("mobile").value,

				travelDate : document.getElementById("travelDate").value,

				persons : document.getElementById("persons").value,

				paymentMethod : document.getElementById("payment").value

			};

			const response = await
			fetch("http://localhost:8080/api/booking", {

				method : "POST",

				headers : {

					"Content-Type" : "application/json"

				},

				body : JSON.stringify(booking)

			});

			if (response.ok) {

				alert("🎉 Booking Successful!");

				window.location.href = "bookingHistory";

			}

			else {

				alert("Booking Failed");

			}

		}
	</script>



	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>