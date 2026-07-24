<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Manage Users | Travel Recommendation System</title>


<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">


<link
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
rel="stylesheet">



<style>


*{

margin:0;
padding:0;
box-sizing:border-box;

}


body{

font-family:'Segoe UI',sans-serif;

background:#f1f5f9;

}





/* ================= SIDEBAR ================= */


.sidebar{


position:fixed;

left:0;

top:0;

width:270px;

height:100vh;


background:

linear-gradient(180deg,#2563eb,#1e40af);


padding:25px 15px;


z-index:1000;

transition:.4s;


}




.logo{


text-align:center;

color:white;

margin-bottom:35px;


}



.logo i{


font-size:45px;


}



.logo h2{


font-weight:700;

margin-top:10px;


}




.sidebar a{


display:flex;


align-items:center;


gap:15px;


padding:15px 18px;


margin-bottom:10px;


color:white;


text-decoration:none;


border-radius:12px;


transition:.3s;


}




.sidebar a:hover{


background:white;


color:#2563eb;


transform:translateX(8px);


}






/* ================= MAIN ================= */


.main{


margin-left:270px;


padding:25px;


}






/* ================= TOPBAR ================= */


.topbar{


background:white;


padding:20px 25px;


border-radius:18px;


display:flex;


justify-content:space-between;


align-items:center;


box-shadow:

0 10px 25px rgba(0,0,0,.08);


margin-bottom:30px;


}




.topbar h3{


font-weight:700;


}



.profile{


color:#2563eb;


font-weight:600;


}



.menu-btn{


display:none;


font-size:25px;


cursor:pointer;


}





/* ================= USER CARDS ================= */


.user-card{


padding:25px;


border-radius:20px;


color:white;


height:150px;


box-shadow:

0 15px 30px rgba(0,0,0,.15);


transition:.3s;


}



.user-card:hover{


transform:translateY(-8px);


}



.user-card i{


font-size:40px;


}



.user-card h2{


font-size:35px;


margin-top:10px;


}



.user-card p{


margin:0;


font-size:17px;


}





.total-users{


background:

linear-gradient(135deg,#2563eb,#60a5fa);


}



.active-users{


background:

linear-gradient(135deg,#059669,#34d399);


}



.pending-users{


background:

linear-gradient(135deg,#f59e0b,#fcd34d);


color:#111;


}



.blocked-users{


background:

linear-gradient(135deg,#dc2626,#fb7185);


}






/* ================= RESPONSIVE ================= */


@media(max-width:992px){


.sidebar{


left:-270px;


}



.sidebar.active{


left:0;


}



.main{


margin-left:0;


}



.menu-btn{


display:block;


}



}



@media(max-width:576px){


.main{


padding:15px;


}



.topbar{


flex-direction:column;


align-items:flex-start;


gap:15px;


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




<a href="adminDashboard.jsp">

<i class="fa-solid fa-chart-line"></i>

Dashboard

</a>




<a href="manageDestination.jsp">

<i class="fa-solid fa-location-dot"></i>

Destinations

</a>




<a href="manageBooking.jsp">

<i class="fa-solid fa-calendar-check"></i>

Bookings

</a>




<a href="manageUsers.jsp">

<i class="fa-solid fa-users"></i>

Users

</a>




<a href="index.jsp">

<i class="fa-solid fa-house"></i>

Home

</a>




<a href="logout">

<i class="fa-solid fa-right-from-bracket"></i>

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

<i class="fa-solid fa-users text-primary"></i>

Manage Users

</h3>




<div class="profile">

<i class="fa-solid fa-user-shield"></i>

Administrator

</div>



</div>





<!-- USER STATISTICS -->


<div class="row g-4 mb-4">



<div class="col-xl-3 col-md-6">


<div class="user-card total-users">


<i class="fa-solid fa-users"></i>


<h2>1250</h2>


<p>Total Users</p>


</div>


</div>





<div class="col-xl-3 col-md-6">


<div class="user-card active-users">


<i class="fa-solid fa-user-check"></i>


<h2>980</h2>


<p>Active Users</p>


</div>


</div>





<div class="col-xl-3 col-md-6">


<div class="user-card pending-users">


<i class="fa-solid fa-user-clock"></i>


<h2>210</h2>


<p>Pending Users</p>


</div>


</div>





<div class="col-xl-3 col-md-6">


<div class="user-card blocked-users">


<i class="fa-solid fa-user-slash"></i>


<h2>60</h2>


<p>Blocked Users</p>


</div>


</div>



</div>
<!-- ================= SEARCH SECTION ================= -->


<div class="card border-0 shadow-sm rounded-4 p-4 mb-4">


<div class="row g-3 align-items-center">



<div class="col-lg-5 col-md-6">


<div class="input-group">


<span class="input-group-text bg-primary text-white">

<i class="fa-solid fa-search"></i>

</span>


<input type="text"

class="form-control"

placeholder="Search user by name, email or mobile">


</div>


</div>





<div class="col-lg-3 col-md-6">


<select class="form-select">


<option selected>

All Users

</option>


<option>

Active

</option>


<option>

Pending

</option>


<option>

Blocked

</option>


</select>


</div>






<div class="col-lg-2 col-md-6">


<button class="btn btn-primary w-100 rounded-pill">


<i class="fa-solid fa-filter"></i>

Filter


</button>


</div>







<div class="col-lg-2 col-md-6">


<button class="btn btn-success w-100 rounded-pill">


<i class="fa-solid fa-user-plus"></i>

Add User


</button>


</div>




</div>



</div>







<!-- ================= USERS TABLE ================= -->



<div class="card border-0 shadow-sm rounded-4 p-4">



<div class="d-flex justify-content-between align-items-center mb-4">



<h4 class="fw-bold">


<i class="fa-solid fa-users text-primary"></i>


Registered Users


</h4>



<button class="btn btn-primary rounded-pill px-4">


<i class="fa-solid fa-download"></i>


Export


</button>



</div>







<div class="table-responsive">



<table class="table table-hover align-middle">



<thead class="table-primary">



<tr>


<th>ID</th>


<th>Profile</th>


<th>Name</th>


<th>Email</th>


<th>Mobile</th>


<th>City</th>


<th>Status</th>


<th>Action</th>


</tr>


</thead>







<tbody>





<tr>


<td>

U101

</td>





<td>


<img

src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"

width="50"

height="50"

class="rounded-circle">


</td>






<td>

<strong>

Shriram Gawali

</strong>

</td>





<td>

shriram@gmail.com

</td>





<td>

9876543210

</td>





<td>

Pune

</td>





<td>


<span class="badge bg-success rounded-pill px-3 py-2">

Active

</span>


</td>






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


<td>

U102

</td>





<td>


<img

src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"

width="50"

height="50"

class="rounded-circle">


</td>






<td>

<strong>

Rahul Patil

</strong>

</td>





<td>

rahul@gmail.com

</td>





<td>

9876501234

</td>





<td>

Mumbai

</td>





<td>


<span class="badge bg-success rounded-pill px-3 py-2">

Active

</span>


</td>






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


<td>

U103

</td>





<td>


<img

src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"

width="50"

height="50"

class="rounded-circle">


</td>






<td>

<strong>

Priya Sharma

</strong>

</td>





<td>

priya@gmail.com

</td>





<td>

9988776655

</td>





<td>

Nashik

</td>





<td>


<span class="badge bg-warning text-dark rounded-pill px-3 py-2">

Pending

</span>


</td>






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


<td>

U104

</td>





<td>


<img

src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"

width="50"

height="50"

class="rounded-circle">


</td>






<td>

<strong>

Amit Joshi

</strong>

</td>





<td>

amit@gmail.com

</td>





<td>

9988665544

</td>





<td>

Nagpur

</td>





<td>


<span class="badge bg-danger rounded-pill px-3 py-2">

Blocked

</span>


</td>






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


<td>

U105

</td>





<td>


<img

src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"

width="50"

height="50"

class="rounded-circle">


</td>






<td>

<strong>

Neha Verma

</strong>

</td>





<td>

neha@gmail.com

</td>





<td>

9876541230

</td>





<td>

Aurangabad

</td>





<td>


<span class="badge bg-success rounded-pill px-3 py-2">

Active

</span>


</td>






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


<i class="fa-solid fa-plane"></i>


Travel Recommendation System - Admin Panel


</h5>



<p class="mb-0 text-muted">


Manage all registered customers and maintain user activities easily.


</p>



</div>


</div>







</div>
<!-- MAIN END -->







<!-- BOOTSTRAP JS -->


<script

src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">

</script>







<script>


function toggleMenu(){


document

.getElementById("sidebar")

.classList.toggle("active");


}


</script>






</body>


</html>