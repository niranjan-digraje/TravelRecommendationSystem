<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Favorite Destinations</title>


<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">


<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">



<style>
* {
	font-family: 'Segoe UI', sans-serif;
}

body {
	background: linear-gradient(135deg, #eef5ff, #ffffff);
	min-height: 100vh;
}

/* Navbar */
.navbar {
	background: linear-gradient(90deg, #0062ff, #00c6ff);
	padding: 15px 0;
	box-shadow: 0 5px 20px rgba(0, 0, 0, .2);
}

.navbar-brand {
	color: white !important;
	font-size: 28px;
	font-weight: 800;
}

.nav-link {
	color: white !important;
	margin-left: 20px;
	font-weight: 500;
	transition: .3s;
}

.nav-link:hover {
	color: #ffe600 !important;
}

/* Title */
.page-title {
	margin: 50px 0;
	text-align: center;
	font-size: 36px;
	font-weight: 800;
	color: #0062ff;
}

/* Cards */
.destination-card {
	border: none;
	border-radius: 25px;
	overflow: hidden;
	background: white;
	box-shadow: 0 15px 35px rgba(0, 0, 0, .12);
	transition: .4s;
}

.destination-card:hover {
	transform: translateY(-12px);
}

.destination-image {
	position: relative;
}

.destination-card img {
	height: 260px;
	width: 100%;
	object-fit: cover;
}

.favorite-badge {
	position: absolute;
	top: 15px;
	right: 15px;
	height: 45px;
	width: 45px;
	border-radius: 50%;
	background: white;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 22px;
	color: red;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .25);
}

.card-body {
	padding: 25px;
}

.card-title {
	font-size: 26px;
	font-weight: 800;
	color: #0062ff;
}

.card-text {
	color: #666;
	line-height: 1.6;
}

.price {
	background: #dcfce7;
	color: #16a34a;
	font-weight: 700;
	padding: 8px 15px;
	border-radius: 25px;
}

.rating {
	background: #fff7ed;
	color: #f97316;
	font-weight: 700;
	padding: 8px 15px;
	border-radius: 25px;
}

/* Buttons */
.btn-book {
	background: linear-gradient(90deg, #00b09b, #96c93d);
	border: none;
	color: white;
	padding: 12px;
	border-radius: 30px;
	font-weight: 600;
}

.btn-remove {
	border-radius: 30px;
	padding: 12px;
}

.btn:hover {
	transform: scale(1.03);
}

/* Empty style */
.section-info {
	background: white;
	padding: 30px;
	border-radius: 20px;
	text-align: center;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .1);
}

/* Footer */
footer {
	margin-top: 70px;
	background: #111827;
	color: white;
	padding: 30px;
}

footer h5 {
	font-weight: 700;
}
</style>


</head>




<body>





	<!-- NAVBAR -->


	<nav class="navbar navbar-expand-lg">


		<div class="container">


			<a class="navbar-brand" href="recommendation.jsp"> <i
				class="fa-solid fa-earth-asia"></i> Travel AI


			</a>





			<button class="navbar-toggler bg-light" data-bs-toggle="collapse"
				data-bs-target="#menu">


				<span class="navbar-toggler-icon"></span>


			</button>





			<div class="collapse navbar-collapse" id="menu">



				<ul class="navbar-nav ms-auto">


					<li class="nav-item"><a class="nav-link"
						href="recommendation.jsp"> <i class="fa-solid fa-house"></i>

							Home

					</a></li>





					<li class="nav-item"><a class="nav-link"
						href="bookingHistory.jsp"> <i class="fa-solid fa-ticket"></i>

							Bookings

					</a></li>





					<li class="nav-item"><a class="nav-link" href="profile.jsp">

							<i class="fa-solid fa-user"></i> Profile

					</a></li>





					<li class="nav-item"><a class="nav-link text-warning"
						href="logout"> <i class="fa-solid fa-right-from-bracket"></i>

							Logout

					</a></li>



				</ul>


			</div>


		</div>


	</nav>







	<div class="container">


		<h2 class="page-title">❤️ My Favorite Destinations</h2>





		<div class="row g-4">







			<!-- Goa Card -->


			<div class="col-lg-4 col-md-6">


				<div class="card destination-card">



					<div class="destination-image">


						<img
							src="https://images.unsplash.com/photo-1518509562904-e7ef99cdcc86"
							class="card-img-top">



						<div class="favorite-badge">

							<i class="fa-solid fa-heart"></i>

						</div>


					</div>





					<div class="card-body">



						<h3 class="card-title">Goa</h3>



						<p class="card-text">Beautiful beaches, nightlife and exciting
							water sports.</p>




						<div class="d-flex justify-content-between">


							<span class="price"> ₹18,000 </span> <span class="rating">

								⭐ 4.8 </span>


						</div>





						<div class="mt-4 d-grid gap-2">


							<a href="booking.jsp" class="btn btn-book"> <i
								class="fa-solid fa-ticket"></i> Book Now


							</a>




							<button class="btn btn-outline-danger btn-remove">


								<i class="fa-solid fa-trash"></i> Remove Favorite


							</button>


						</div>



					</div>


				</div>


			</div>









			<!-- Manali Card -->


			<div class="col-lg-4 col-md-6">


				<div class="card destination-card">


					<div class="destination-image">


						<img
							src="https://images.unsplash.com/photo-1626621341517-bbf3d9990a23"
							class="card-img-top">



						<div class="favorite-badge">

							<i class="fa-solid fa-heart"></i>

						</div>


					</div>





					<div class="card-body">


						<h3 class="card-title">Manali</h3>



						<p class="card-text">Snow mountains, adventure sports and
							beautiful valleys.</p>




						<div class="d-flex justify-content-between">


							<span class="price"> ₹24,500 </span> <span class="rating">

								⭐ 4.9 </span>



						</div>





						<div class="mt-4 d-grid gap-2">


							<a href="booking.jsp" class="btn btn-book"> <i
								class="fa-solid fa-ticket"></i> Book Now


							</a>




							<button class="btn btn-outline-danger btn-remove">


								<i class="fa-solid fa-trash"></i> Remove Favorite


							</button>


						</div>



					</div>


				</div>


			</div>









			<!-- Kerala Card -->


			<div class="col-lg-4 col-md-6">


				<div class="card destination-card">



					<div class="destination-image">


						<img
							src="https://images.unsplash.com/photo-1593693397690-362cb9666fc2"
							class="card-img-top">



						<div class="favorite-badge">

							<i class="fa-solid fa-heart"></i>

						</div>


					</div>





					<div class="card-body">


						<h3 class="card-title">Kerala</h3>



						<p class="card-text">Backwaters, houseboats and peaceful
							natural beauty.</p>




						<div class="d-flex justify-content-between">


							<span class="price"> ₹21,000 </span> <span class="rating">

								⭐ 4.7 </span>



						</div>






						<div class="mt-4 d-grid gap-2">


							<a href="booking.jsp" class="btn btn-book"> <i
								class="fa-solid fa-ticket"></i> Book Now


							</a>




							<button class="btn btn-outline-danger btn-remove">


								<i class="fa-solid fa-trash"></i> Remove Favorite


							</button>


						</div>




					</div>


				</div>


			</div>






		</div>


	</div>








	<footer>


		<div class="container text-center">


			<h5>Travel Recommendation System</h5>


			<p>Save your favorite places and plan your next adventure with
				AI.</p>


		</div>


	</footer>







	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


</body>


</html>