<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Profile | Travel AI</title>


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
	background: linear-gradient(135deg, #eaf4ff, #ffffff);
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

/* Profile Cards */
.profile-card {
	background: rgba(255, 255, 255, .85);
	backdrop-filter: blur(10px);
	border-radius: 25px;
	padding: 35px;
	box-shadow: 0 15px 35px rgba(0, 0, 0, .12);
	transition: .4s;
}

.profile-card:hover {
	transform: translateY(-8px);
}

/* Profile Image */
.profile-img {
	width: 170px;
	height: 170px;
	border-radius: 50%;
	object-fit: cover;
	border: 6px solid #0062ff;
	padding: 5px;
	background: white;
}

#userName {
	color: #0062ff;
	font-weight: 800;
}

/* Stats */
.stat-box {
	background: white;
	border-radius: 15px;
	padding: 20px;
	text-align: center;
	box-shadow: 0 5px 20px rgba(0, 0, 0, .1);
}

.stat-box i {
	font-size: 35px;
	color: #0062ff;
}

.stat-box h4 {
	margin-top: 10px;
	font-weight: 800;
}

/* Form */
.form-control, .form-select {
	height: 50px;
	border-radius: 15px;
	border: 1px solid #ddd;
}

textarea.form-control {
	height: auto;
}

.form-control:focus, .form-select:focus {
	border-color: #0062ff;
	box-shadow: 0 0 10px rgba(0, 98, 255, .2);
}

.section-title {
	color: #0062ff;
	font-weight: 800;
}

/* Button */
.btn-save {
	width: 100%;
	padding: 15px;
	border-radius: 40px;
	border: none;
	font-size: 18px;
	font-weight: 600;
	background: linear-gradient(90deg, #0062ff, #00c6ff);
}

.btn-save:hover {
	transform: scale(1.03);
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


			<a class="navbar-brand"> <i class="fa-solid fa-earth-asia"></i>

				Travel AI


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



					<li class="nav-item"><a class="nav-link" href="favorites.jsp">

							<i class="fa-solid fa-heart"></i> Favorites

					</a></li>



					<li class="nav-item"><a class="nav-link text-warning"
						href="logout"> <i class="fa-solid fa-right-from-bracket"></i>

							Logout

					</a></li>



				</ul>


			</div>


		</div>


	</nav>






	<div class="container mt-5 mb-5">


		<div class="row g-4">





			<!-- LEFT PROFILE -->


			<div class="col-lg-4">


				<div class="profile-card text-center">



					<img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
						class="profile-img">



					<h3 class="mt-3" id="userName">Shriram Gawali</h3>



					<p class="text-muted">

						<i class="fa-solid fa-plane"></i> Travel Explorer

					</p>



					<input type="file" class="form-control mt-4">





					<div class="row mt-4">


						<div class="col-4">

							<div class="stat-box">

								<i class="fa-solid fa-plane"></i>

								<h4>12</h4>

								<small> Trips </small>


							</div>


						</div>




						<div class="col-4">

							<div class="stat-box">

								<i class="fa-solid fa-heart"></i>

								<h4>8</h4>

								<small> Saved </small>


							</div>


						</div>




						<div class="col-4">

							<div class="stat-box">

								<i class="fa-solid fa-star"></i>

								<h4>4.9</h4>

								<small> Rating </small>


							</div>


						</div>



					</div>



				</div>


			</div>







			<!-- RIGHT PROFILE FORM -->


			<div class="col-lg-8">


				<div class="profile-card">


					<h3 class="section-title mb-4">

						<i class="fa-solid fa-user"></i> My Profile

					</h3>



					<div class="row">


						<div class="col-md-6 mb-3">


							<label> Full Name </label> <input class="form-control"
								value="Shriram Gawali">


						</div>




						<div class="col-md-6 mb-3">


							<label> Email </label> <input class="form-control"
								value="shriram@gmail.com">


						</div>





						<div class="col-md-6 mb-3">


							<label> Mobile </label> <input class="form-control"
								value="9876543210">


						</div>




						<div class="col-md-6 mb-3">


							<label> Gender </label> <select class="form-select">

								<option>Male</option>

								<option>Female</option>

								<option>Other</option>

							</select>


						</div>





						<div class="col-12 mb-3">


							<label> Address </label>


							<textarea class="form-control" rows="3">

Pune, Maharashtra

</textarea>


						</div>



					</div>





					<hr>



					<h4 class="section-title">

						<i class="fa-solid fa-lock"></i> Change Password

					</h4>



					<div class="row mt-3">


						<div class="col-md-6 mb-3">


							<input type="password" class="form-control"
								placeholder="New Password">


						</div>




						<div class="col-md-6 mb-3">


							<input type="password" class="form-control"
								placeholder="Confirm Password">


						</div>



					</div>





					<button class="btn btn-primary btn-save">

						<i class="fa-solid fa-floppy-disk"></i> Update Profile

					</button>




				</div>


			</div>


		</div>


	</div>





	<footer>


		<div class="container text-center">


			<h5>Travel Recommendation System</h5>


			<p>Discover the world with AI-powered personalized travel
				recommendations.</p>


		</div>


	</footer>





	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>