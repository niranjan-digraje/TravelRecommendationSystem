<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Manage Bookings | Travel Recommendation System</title>


<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">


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
	transition: .4s;
	z-index: 1000;
}

.sidebar .logo {
	text-align: center;
	color: white;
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
	padding: 15px 18px;
	margin-bottom: 10px;
	border-radius: 12px;
	color: white;
	text-decoration: none;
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

/* ================= STAT CARDS ================= */
.stat-card {
	padding: 25px;
	border-radius: 20px;
	color: white;
	height: 150px;
	box-shadow: 0 15px 30px rgba(0, 0, 0, .15);
	transition: .3s;
}

.stat-card:hover {
	transform: translateY(-8px);
}

.stat-card i {
	font-size: 40px;
}

.stat-card h2 {
	font-size: 35px;
	margin-top: 10px;
}

.stat-card p {
	margin: 0;
	font-size: 17px;
}

.total {
	background: linear-gradient(135deg, #2563eb, #60a5fa);
}

.confirmed {
	background: linear-gradient(135deg, #059669, #34d399);
}

.pending {
	background: linear-gradient(135deg, #f59e0b, #fcd34d);
	color: #111;
}

.cancelled {
	background: linear-gradient(135deg, #dc2626, #fb7185);
}

/* ================= SEARCH ================= */
.search-box {
	background: white;
	padding: 25px;
	border-radius: 20px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
}

.form-control, .form-select {
	border-radius: 12px;
	height: 50px;
}

.btn-search {
	background: linear-gradient(135deg, #2563eb, #60a5fa);
	border: none;
	color: white;
	border-radius: 12px;
	font-weight: 600;
}

/* RESPONSIVE */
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
	.topbar {
		flex-direction: column;
		align-items: flex-start;
		gap: 15px;
	}
	.main {
		padding: 15px;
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



			<h3>

				<i class="fa-solid fa-calendar-check text-primary"></i> Manage
				Bookings

			</h3>



			<div class="profile">


				<i class="fa-solid fa-user-shield"></i> Administrator


			</div>



		</div>
		<!-- ================= BOOKING STATISTICS ================= -->


		<div class="row g-4 mb-4">



			<div class="col-xl-3 col-md-6">


				<div class="stat-card total">


					<i class="fa-solid fa-ticket"></i>


					<h2>250</h2>


					<p>Total Bookings</p>


				</div>


			</div>






			<div class="col-xl-3 col-md-6">


				<div class="stat-card confirmed">


					<i class="fa-solid fa-circle-check"></i>


					<h2>180</h2>


					<p>Confirmed</p>


				</div>


			</div>






			<div class="col-xl-3 col-md-6">


				<div class="stat-card pending">


					<i class="fa-solid fa-clock"></i>


					<h2>45</h2>


					<p>Pending</p>


				</div>


			</div>






			<div class="col-xl-3 col-md-6">


				<div class="stat-card cancelled">


					<i class="fa-solid fa-ban"></i>


					<h2>25</h2>


					<p>Cancelled</p>


				</div>


			</div>




		</div>







		<!-- ================= SEARCH SECTION ================= -->



		<div class="search-box mb-4">



			<div class="row g-3">



				<div class="col-lg-4 col-md-6">


					<input type="text" class="form-control"
						placeholder="Search booking ID or customer">


				</div>





				<div class="col-lg-3 col-md-6">


					<select class="form-select">


						<option selected>All Status</option>


						<option>Confirmed</option>


						<option>Pending</option>


						<option>Cancelled</option>


					</select>


				</div>






				<div class="col-lg-3 col-md-6">


					<input type="date" class="form-control">


				</div>






				<div class="col-lg-2 col-md-6">


					<button class="btn btn-search w-100">


						<i class="fa-solid fa-search"></i> Search


					</button>


				</div>




			</div>



		</div>







		<!-- ================= BOOKING TABLE ================= -->



		<div class="table-card bg-white p-4 rounded-4 shadow-sm">



			<div class="d-flex justify-content-between align-items-center mb-4">



				<h4 class="fw-bold">


					<i class="fa-solid fa-list text-primary"></i> All Bookings


				</h4>



				<button class="btn btn-primary rounded-pill px-4">


					<i class="fa-solid fa-plus"></i> New Booking


				</button>




			</div>








			<div class="table-responsive">



				<table class="table table-hover align-middle">



					<thead class="table-primary">



						<tr>


							<th>ID</th>


							<th>User</th>


							<th>Destination</th>


							<th>Date</th>


							<th>People</th>


							<th>Amount</th>


							<th>Status</th>


							<th>Action</th>



						</tr>



					</thead>





					<tbody>





						<tr>


							<td>BK101</td>



							<td><strong> Shriram Gawali </strong></td>



							<td>Goa Beach</td>



							<td>15 Aug 2026</td>



							<td>2</td>



							<td>₹18,000</td>



							<td><span class="badge bg-success px-3 py-2">


									Confirmed </span></td>



							<td>


								<button class="btn btn-warning btn-sm rounded-pill me-1">


									<i class="fa-solid fa-pen"></i>


								</button>





								<button class="btn btn-danger btn-sm rounded-pill">


									<i class="fa-solid fa-trash"></i>


								</button>


							</td>



						</tr>







						<tr>


							<td>BK102</td>



							<td><strong> Rahul Patil </strong></td>



							<td>Manali</td>



							<td>20 Aug 2026</td>



							<td>4</td>



							<td>₹24,500</td>



							<td><span class="badge bg-warning text-dark px-3 py-2">


									Pending </span></td>



							<td>


								<button class="btn btn-warning btn-sm rounded-pill me-1">


									<i class="fa-solid fa-pen"></i>


								</button>





								<button class="btn btn-danger btn-sm rounded-pill">


									<i class="fa-solid fa-trash"></i>


								</button>


							</td>



						</tr>







						<tr>


							<td>BK103</td>



							<td><strong> Priya Sharma </strong></td>



							<td>Kerala</td>



							<td>28 Aug 2026</td>



							<td>3</td>



							<td>₹21,000</td>



							<td><span class="badge bg-danger px-3 py-2">


									Cancelled </span></td>



							<td>


								<button class="btn btn-warning btn-sm rounded-pill me-1">


									<i class="fa-solid fa-pen"></i>


								</button>





								<button class="btn btn-danger btn-sm rounded-pill">


									<i class="fa-solid fa-trash"></i>


								</button>


							</td>



						</tr>
					</tbody>


				</table>


			</div>


		</div>






		<!-- ================= FOOTER ================= -->


		<div class="card border-0 shadow-sm rounded-4 mt-4">


			<div class="card-body text-center">


				<h5 class="text-primary fw-bold">


					<i class="fa-solid fa-plane"></i> Travel Recommendation System


				</h5>



				<p class="mb-0 text-muted">Manage customer bookings efficiently
					with Travel Admin Dashboard.</p>



			</div>


		</div>







	</div>
	<!-- MAIN END -->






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