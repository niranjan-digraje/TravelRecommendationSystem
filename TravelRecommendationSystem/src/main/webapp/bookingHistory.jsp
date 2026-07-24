<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">


<title>Booking History | Travel Recommendation</title>


<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">


<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">



<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', sans-serif;
}

body {
	background: linear-gradient(135deg, #eef7ff, #ffffff);
}

/* NAVBAR */
.navbar {
	background: linear-gradient(90deg, #0062ff, #00c6ff);
	padding: 15px 0;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .15);
}

.navbar-brand {
	color: white !important;
	font-size: 28px;
	font-weight: 800;
}

.nav-link {
	color: white !important;
	font-weight: 600;
	margin-left: 20px;
	transition: .3s;
}

.nav-link:hover {
	color: #ffe600 !important;
	transform: translateY(-3px);
}

/* TITLE */
.page-title {
	margin: 45px 0;
	text-align: center;
	font-size: 38px;
	font-weight: 800;
	color: #0062ff;
}

/* SUMMARY CARDS */
.summary-card {
	background: white;
	padding: 25px;
	border-radius: 25px;
	box-shadow: 0 15px 35px rgba(0, 0, 0, .12);
	display: flex;
	align-items: center;
	gap: 20px;
	transition: .3s;
}

.summary-card:hover {
	transform: translateY(-8px);
}

.summary-card i {
	width: 65px;
	height: 65px;
	display: flex;
	align-items: center;
	justify-content: center;
	background: linear-gradient(135deg, #0062ff, #00c6ff);
	color: white;
	font-size: 28px;
	border-radius: 20px;
}

.summary-card h3 {
	font-weight: 800;
	margin: 0;
}

/* TABLE */
.table-card {
	background: rgba(255, 255, 255, .85);
	backdrop-filter: blur(15px);
	padding: 30px;
	border-radius: 30px;
	box-shadow: 0 15px 40px rgba(0, 0, 0, .15);
}

.table {
	margin: 0;
}

.table thead th {
	background: linear-gradient(90deg, #0062ff, #00c6ff) !important;
	color: white;
	padding: 18px;
	border: none;
}

.table tbody td {
	padding: 18px;
}

.table tbody tr {
	transition: .3s;
}

.table tbody tr:hover {
	background: #edf6ff;
	transform: scale(1.01);
}

.badge {
	padding: 10px 18px;
	border-radius: 20px;
	font-size: 14px;
}

/* BUTTON */
.btn {
	border-radius: 25px;
	font-weight: 600;
	padding: 8px 18px;
}

.btn-primary {
	background: linear-gradient(90deg, #0062ff, #00c6ff);
	border: none;
}

.btn-danger {
	border: none;
}

/* FOOTER */
footer {
	margin-top: 60px;
	background: #111827;
	color: white;
	padding: 30px;
}

footer h5 {
	color: #00c6ff;
	font-weight: 800;
}

@media ( max-width :768px) {
	.page-title {
		font-size: 28px;
	}
	.table {
		font-size: 14px;
	}
	.navbar-brand {
		font-size: 22px;
	}
}
</style>



</head>




<body>



	<!-- NAVBAR -->

	<nav class="navbar navbar-expand-lg">


		<div class="container">


			<a class="navbar-brand"> <i class="fa-solid fa-earth-asia"></i>

				Travel Recommendation

			</a>



			<button class="navbar-toggler bg-white" data-bs-toggle="collapse"
				data-bs-target="#menu">


				<span class="navbar-toggler-icon"></span>


			</button>



			<div class="collapse navbar-collapse" id="menu">


				<ul class="navbar-nav ms-auto">


					<li class="nav-item"><a class="nav-link" href="recommendation.jsp">

							<i class="fa fa-home"></i> Home

					</a></li>



					<li class="nav-item"><a class="nav-link" href="favorites.jsp">

							<i class="fa fa-heart"></i> Favorites

					</a></li>



					<li class="nav-item"><a class="nav-link" href="profile.jsp"> <i
							class="fa fa-user"></i> Profile

					</a></li>



					<li class="nav-item"><a class="nav-link text-warning"
						href="logout"> <i class="fa fa-sign-out"></i> Logout

					</a></li>



				</ul>



			</div>


		</div>


	</nav>







	<div class="container">



		<h2 class="page-title">

			<i class="fa-solid fa-suitcase-rolling"></i> My Booking History

		</h2>





		<!-- SUMMARY -->


		<div class="row g-4 mb-5">


			<div class="col-md-4">


				<div class="summary-card">


					<i class="fa fa-ticket"></i>


					<div>

						<h3>4</h3>

						<p>Total Trips</p>


					</div>


				</div>


			</div>




			<div class="col-md-4">


				<div class="summary-card">


					<i class="fa fa-check-circle"></i>


					<div>

						<h3>2</h3>

						<p>Confirmed</p>


					</div>


				</div>


			</div>




			<div class="col-md-4">


				<div class="summary-card">


					<i class="fa fa-wallet"></i>


					<div>

						<h3>₹1.09L</h3>

						<p>Total Spent</p>


					</div>


				</div>


			</div>



		</div>







		<!-- TABLE -->


		<div class="table-card">


			<div class="table-responsive">


				<table class="table table-hover align-middle">


					<thead>

						<tr>


							<th>Booking ID</th>

							<th>Destination</th>

							<th>Date</th>

							<th>Travelers</th>

							<th>Amount</th>

							<th>Payment</th>

							<th>Status</th>

							<th>Action</th>


						</tr>


					</thead>




					<tbody>


						<tr>


							<td>BK101</td>


							<td><i class="fa fa-location-dot text-primary"></i> Goa</td>


							<td>15 Aug 2026</td>


							<td>2</td>


							<td>₹18,000</td>


							<td>UPI</td>


							<td><span class="badge bg-success"> Confirmed </span></td>


							<td>


								<button class="btn btn-primary btn-sm">

									<i class="fa fa-download"></i> Ticket

								</button>


								<button class="btn btn-danger btn-sm">Cancel</button>


							</td>



						</tr>






						<tr>


							<td>BK102</td>


							<td><i class="fa fa-mountain text-primary"></i> Manali</td>


							<td>20 Sep 2026</td>


							<td>4</td>


							<td>₹25,000</td>


							<td>Card</td>


							<td><span class="badge bg-warning text-dark"> Pending

							</span></td>


							<td>


								<button class="btn btn-primary btn-sm">Ticket</button>


								<button class="btn btn-danger btn-sm">Cancel</button>


							</td>


						</tr>






						<tr>


							<td>BK103</td>


							<td><i class="fa fa-tree text-primary"></i> Kerala</td>


							<td>10 Oct 2026</td>


							<td>3</td>


							<td>₹21,000</td>


							<td>Net Banking</td>


							<td><span class="badge bg-success"> Confirmed </span></td>



							<td>


								<button class="btn btn-primary btn-sm">Ticket</button>


								<button class="btn btn-danger btn-sm">Cancel</button>


							</td>


						</tr>



					</tbody>


				</table>


			</div>


		</div>



	</div>








	<footer>


		<div class="container text-center">


			<h5>Travel Recommendation System</h5>


			<p>Manage all your journeys, tickets and upcoming adventures in
				one place.</p>


		</div>


	</footer>





	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>



</body>

</html>