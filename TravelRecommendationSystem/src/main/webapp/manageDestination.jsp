<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Manage Destinations | Travel Recommendation System</title>


<!-- Bootstrap -->

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">


<!-- Font Awesome -->

<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
	rel="stylesheet">



<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', sans-serif;
	background: #f1f5f9;
}

/* ================= SIDEBAR ================= */
.sidebar {
	position: fixed;
	left: 0;
	top: 0;
	width: 270px;
	height: 100vh;
	background: linear-gradient(180deg, #2563eb, #1e40af);
	padding: 25px 15px;
	color: white;
	transition: .4s;
	z-index: 1000;
}

.sidebar .logo {
	text-align: center;
	margin-bottom: 35px;
}

.logo i {
	font-size: 45px;
}

.logo h2 {
	font-weight: 700;
	margin-top: 10px;
}

.sidebar a {
	display: flex;
	align-items: center;
	gap: 15px;
	color: white;
	padding: 15px 18px;
	margin-bottom: 10px;
	border-radius: 12px;
	text-decoration: none;
	font-size: 16px;
	transition: .3s;
}

.sidebar a:hover {
	background: white;
	color: #2563eb;
	transform: translateX(8px);
}

/* ================= MAIN ================= */
.main {
	margin-left: 270px;
	padding: 25px;
	transition: .4s;
}

/* ================= TOPBAR ================= */
.topbar {
	background: white;
	padding: 20px 25px;
	border-radius: 18px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
	margin-bottom: 30px;
}

.topbar h3 {
	font-weight: 700;
}

.profile {
	color: #2563eb;
	font-weight: 600;
}

.menu-btn {
	display: none;
	font-size: 25px;
	cursor: pointer;
}

/* ================= CARD ================= */
.card {
	border: none;
	border-radius: 20px;
	background: white;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
}

.card h4 {
	font-weight: 700;
	color: #1e293b;
}

/* ================= FORM ================= */
.form-control, .form-select {
	border-radius: 12px;
	padding: 12px;
	border: 1px solid #dbeafe;
}

.form-control:focus, .form-select:focus {
	border-color: #2563eb;
	box-shadow: 0 0 0 .2rem rgba(37, 99, 235, .2);
}

label {
	font-weight: 600;
	margin-bottom: 8px;
}

/* ================= BUTTON ================= */
.btn {
	border-radius: 12px;
	padding: 10px 20px;
	font-weight: 600;
}

/* ================= TABLE ================= */
.table-card {
	background: white;
	padding: 25px;
	border-radius: 20px;
	margin-top: 25px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
}

.table thead {
	background: #2563eb;
	color: white;
}

.table th {
	padding: 15px;
}

.destination-image {
	width: 100px;
	height: 75px;
	object-fit: cover;
	border-radius: 12px;
}

/* ================= RESPONSIVE ================= */
@media ( max-width :992px) {
	.sidebar {
		left: -270px;
	}
	.sidebar.active {
		left: 0;
	}
	.main {
		margin-left: 0;
	}
	.menu-btn {
		display: block;
	}
}

@media ( max-width :576px) {
	.main {
		padding: 15px;
	}
	.topbar {
		flex-direction: column;
		align-items: flex-start;
		gap: 15px;
	}
}
</style>


</head>


<body>



	<!-- ================= SIDEBAR ================= -->


	<div class="sidebar" id="sidebar">



		<div class="logo">


			<i class="fa-solid fa-plane"></i>


			<h2>Travel Admin</h2>


		</div>





		<a href="adminDashboard.jsp"> <i class="fa-solid fa-chart-line"></i>

			Dashboard

		</a> <a href="manageDestination.jsp"> <i
			class="fa-solid fa-location-dot"></i> Destinations


		</a> <a href="manageBooking.jsp"> <i
			class="fa-solid fa-calendar-check"></i> Bookings


		</a> <a href="manageUsers.jsp"> <i class="fa-solid fa-users"></i>


			Users


		</a> <a href="index.jsp"> <i class="fa-solid fa-house"></i> Home


		</a> <a href="logout"> <i class="fa-solid fa-right-from-bracket"></i>


			Logout


		</a>




	</div>







	<!-- ================= MAIN ================= -->


	<div class="main">



		<div class="topbar">



			<div class="menu-btn" onclick="toggleMenu()">


				<i class="fa-solid fa-bars"></i>


			</div>





			<h3>


				<i class="fa-solid fa-location-dot text-primary"></i> Manage
				Destinations


			</h3>





			<div class="profile">


				<i class="fa-solid fa-user-shield"></i> Administrator


			</div>




		</div>







		<!-- ================= ADD DESTINATION ================= -->


		<div class="card p-4 mb-4">



			<h4 class="mb-4">


				<i class="fa-solid fa-plus-circle text-primary"></i> Add New
				Destination


			</h4>




			<div class="row">



				<div class="col-lg-6 mb-3">


					<label>Destination Name</label> <input type="text"
						class="form-control" placeholder="Goa">


				</div>





				<div class="col-lg-6 mb-3">


					<label>Location</label> <input type="text" class="form-control"
						placeholder="Goa, India">


				</div>





				<div class="col-lg-6 mb-3">


					<label>Price</label> <input type="number" class="form-control"
						placeholder="18000">


				</div>





				<div class="col-lg-6 mb-3">


					<label>Rating</label> <input type="number" class="form-control"
						placeholder="4.8">


				</div>
				<!-- SEASON -->

				<div class="col-lg-6 mb-3">


					<label>Season</label> <select class="form-select">


						<option>Summer</option>

						<option>Winter</option>

						<option>Monsoon</option>


					</select>


				</div>





				<!-- DURATION -->


				<div class="col-lg-6 mb-3">


					<label>Duration</label> <input type="text" class="form-control"
						placeholder="5 Days">


				</div>





				<!-- IMAGE -->


				<div class="col-12 mb-3">


					<label>Destination Image</label> <input type="file"
						class="form-control">


				</div>





				<!-- DESCRIPTION -->


				<div class="col-12 mb-3">


					<label>Description</label>


					<textarea class="form-control" rows="4"
						placeholder="Enter destination details"></textarea>


				</div>





				<!-- BUTTONS -->


				<div class="col-12">


					<button class="btn btn-success">


						<i class="fa-solid fa-plus"></i> Add Destination


					</button>





					<button class="btn btn-warning ms-2">


						<i class="fa-solid fa-rotate-right"></i> Reset


					</button>



				</div>



			</div>


		</div>







		<!-- ================= ALL DESTINATIONS ================= -->



		<div class="table-card">



			<div class="d-flex justify-content-between align-items-center mb-3">



				<h4>


					<i class="fa-solid fa-list text-primary"></i> All Destinations


				</h4>





				<button class="btn btn-primary">


					<i class="fa-solid fa-plus"></i> Add New


				</button>



			</div>







			<div class="table-responsive">



				<table class="table table-hover align-middle">



					<thead>



						<tr>


							<th>ID</th>


							<th>Image</th>


							<th>Name</th>


							<th>Location</th>


							<th>Price</th>


							<th>Season</th>


							<th>Rating</th>


							<th>Action</th>



						</tr>



					</thead>





					<tbody>






						<tr>



							<td>1</td>





							<td><img
								src="https://images.unsplash.com/photo-1518509562904-e7ef99cdcc86"
								class="destination-image"></td>






							<td><strong> Goa </strong></td>






							<td>Goa, India</td>






							<td>₹18,000</td>






							<td><span class="badge bg-primary"> Summer </span></td>






							<td>⭐ 4.8</td>






							<td>



								<button class="btn btn-sm btn-primary me-1">


									<i class="fa-solid fa-pen"></i> Edit


								</button>






								<button class="btn btn-sm btn-danger">


									<i class="fa-solid fa-trash"></i> Delete


								</button>




							</td>




						</tr>






						<tr>



							<td>2</td>





							<td><img
								src="https://images.unsplash.com/photo-1507525428034-b723cf961d3e"
								class="destination-image"></td>






							<td><strong> Maldives </strong></td>






							<td>Maldives</td>






							<td>₹45,000</td>






							<td><span class="badge bg-success"> Winter </span></td>






							<td>⭐ 4.9</td>






							<td>



								<button class="btn btn-sm btn-primary me-1">


									<i class="fa-solid fa-pen"></i> Edit


								</button>






								<button class="btn btn-sm btn-danger">


									<i class="fa-solid fa-trash"></i> Delete


								</button>




							</td>




						</tr>






						<tr>



							<td>3</td>





							<td><img
								src="https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1"
								class="destination-image"></td>






							<td><strong> Manali </strong></td>






							<td>Himachal Pradesh</td>






							<td>₹22,000</td>






							<td><span class="badge bg-warning text-dark"> Monsoon


							</span></td>






							<td>⭐ 4.7</td>






							<td>



								<button class="btn btn-sm btn-primary me-1">


									<i class="fa-solid fa-pen"></i> Edit


								</button>






								<button class="btn btn-sm btn-danger">


									<i class="fa-solid fa-trash"></i> Delete


								</button>




							</td>




						</tr>
					</tbody>


				</table>


			</div>


		</div>





	</div>
	<!-- END MAIN -->







	<!-- Bootstrap JS -->


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
		
	</script>





	<script>
		function toggleMenu() {

			document.getElementById("sidebar").classList.toggle("active");

		}
	</script>




</body>


</html>