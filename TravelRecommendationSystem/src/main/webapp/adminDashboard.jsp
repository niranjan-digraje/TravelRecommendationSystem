<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Admin Dashboard | Travel Recommendation System</title>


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

/* ================= CARDS ================= */
.dashboard-card {
	padding: 25px;
	border-radius: 20px;
	color: white;
	height: 170px;
	position: relative;
	overflow: hidden;
	transition: .4s;
	box-shadow: 0 15px 30px rgba(0, 0, 0, .15);
}

.dashboard-card:hover {
	transform: translateY(-10px);
}

.dashboard-card i {
	font-size: 45px;
	opacity: .9;
}

.dashboard-card h2 {
	font-size: 35px;
	margin-top: 15px;
}

.dashboard-card p {
	font-size: 17px;
}

.card-users {
	background: linear-gradient(135deg, #2563eb, #60a5fa);
}

.card-destination {
	background: linear-gradient(135deg, #059669, #34d399);
}

.card-booking {
	background: linear-gradient(135deg, #f59e0b, #fcd34d);
	color: #111;
}

.card-revenue {
	background: linear-gradient(135deg, #dc2626, #fb7185);
}

/* ================= QUICK ACTION ================= */
.quick-card {
	background: white;
	padding: 30px;
	border-radius: 20px;
	text-align: center;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
	transition: .3s;
}

.quick-card:hover {
	transform: translateY(-8px);
}

.quick-card i {
	font-size: 45px;
	color: #2563eb;
	margin-bottom: 15px;
}

.quick-card h4 {
	font-weight: 700;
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

/* MOBILE MENU BUTTON */
.menu-btn {
	display: none;
	font-size: 25px;
	cursor: pointer;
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
	.topbar {
		flex-direction: row;
	}
}

@media ( max-width :576px) {
	.topbar {
		flex-direction: column;
		gap: 15px;
		align-items: flex-start;
	}
	.main {
		padding: 15px;
	}
	.dashboard-card {
		height: auto;
	}
}
</style>


</head>


<body>


	<!-- SIDEBAR -->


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



	<!-- MAIN -->


	<div class="main">


		<div class="topbar">


			<div class="menu-btn" onclick="toggleMenu()">

				<i class="fa-solid fa-bars"></i>

			</div>


			<h3>Welcome Admin</h3>


			<div class="profile">

				<i class="fa-solid fa-user-shield"></i> Administrator

			</div>


		</div>
		<!-- ================= DASHBOARD CARDS ================= -->


		<div class="row">


			<div class="col-xl-3 col-md-6 mb-4">

				<div class="dashboard-card card-users">


					<i class="fa-solid fa-users"></i>

					<h2>1250</h2>

					<p>Total Users</p>


				</div>

			</div>




			<div class="col-xl-3 col-md-6 mb-4">


				<div class="dashboard-card card-destination">


					<i class="fa-solid fa-location-dot"></i>


					<h2>84</h2>


					<p>Total Destinations</p>


				</div>


			</div>





			<div class="col-xl-3 col-md-6 mb-4">


				<div class="dashboard-card card-booking">


					<i class="fa-solid fa-ticket"></i>


					<h2>543</h2>


					<p>Total Bookings</p>


				</div>


			</div>





			<div class="col-xl-3 col-md-6 mb-4">


				<div class="dashboard-card card-revenue">


					<i class="fa-solid fa-indian-rupee-sign"></i>


					<h2>₹12.8L</h2>


					<p>Total Revenue</p>


				</div>


			</div>



		</div>






		<!-- ================= QUICK ACTION ================= -->



		<div class="row mt-3">



			<div class="col-lg-4 col-md-6 mb-4">


				<div class="quick-card">


					<i class="fa-solid fa-map-location-dot"></i>


					<h4>Add Destination</h4>


					<p>Create and manage tourist places</p>



					<a href="manageDestination"
						class="btn btn-primary px-4 rounded-pill"> Open </a>



				</div>


			</div>






			<div class="col-lg-4 col-md-6 mb-4">


				<div class="quick-card">


					<i class="fa-solid fa-calendar-days"></i>


					<h4>Manage Bookings</h4>


					<p>Approve customer bookings</p>



					<a href="manageBooking" class="btn btn-success px-4 rounded-pill">

						Open </a>



				</div>


			</div>






			<div class="col-lg-4 col-md-6 mb-4">


				<div class="quick-card">


					<i class="fa-solid fa-user-group"></i>


					<h4>Manage Users</h4>


					<p>View registered customers</p>



					<a href="manageUsers" class="btn btn-warning px-4 rounded-pill">

						Open </a>



				</div>


			</div>



		</div>









		<!-- ================= RECENT BOOKINGS ================= -->



		<div class="table-card">


			<div class="d-flex justify-content-between align-items-center mb-3">


				<h3>Recent Bookings</h3>



				<button class="btn btn-primary rounded-pill">View All</button>



			</div>





			<div class="table-responsive">


				<table class="table table-hover align-middle">


					<thead>


						<tr>

							<th>ID</th>

							<th>User</th>

							<th>Destination</th>

							<th>Date</th>

							<th>Amount</th>

							<th>Status</th>


						</tr>


					</thead>



					<tbody>


						<tr>


							<td>#101</td>


							<td>Rahul Patil</td>


							<td>Goa Beach</td>


							<td>24 July 2026</td>


							<td>₹8500</td>


							<td><span class="badge bg-success"> Confirmed </span></td>


						</tr>






						<tr>


							<td>#102</td>


							<td>Priya Sharma</td>


							<td>Manali</td>


							<td>20 July 2026</td>


							<td>₹12000</td>


							<td><span class="badge bg-warning text-dark"> Pending

							</span></td>


						</tr>







						<tr>


							<td>#103</td>


							<td>Amit Kumar</td>


							<td>Kerala</td>


							<td>15 July 2026</td>


							<td>₹9500</td>


							<td><span class="badge bg-danger"> Cancelled </span></td>


						</tr>



					</tbody>



				</table>


			</div>


		</div>




	</div>






	<!-- Bootstrap JS -->


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>




	<script>
		function toggleMenu() {

			document.getElementById("sidebar").classList.toggle("active");

		}
	</script>



</body>


</html>