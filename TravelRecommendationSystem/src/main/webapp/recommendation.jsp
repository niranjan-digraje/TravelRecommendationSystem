<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">


<title>AI Travel Recommendation System</title>



<!-- Bootstrap -->

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">



<!-- Font Awesome -->

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">





<style>


*{

margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;

}




body{


background:

linear-gradient(135deg,#eef7ff,#ffffff);


min-height:100vh;


}





/* ================= NAVBAR ================= */


.navbar{


background:

linear-gradient(90deg,#0062ff,#00c6ff);


padding:18px 0;


box-shadow:

0 10px 30px rgba(0,0,0,.15);


}




.navbar-brand{


color:white!important;


font-size:30px;


font-weight:800;


letter-spacing:.5px;


}





.nav-link{


color:white!important;


font-weight:600;


margin-left:20px;


transition:.3s;


}



.nav-link:hover{


color:#ffe600!important;


transform:translateY(-3px);


}





/* ================= MAIN ================= */



.container{


max-width:1200px;


}






/* ================= AI SEARCH CARD ================= */


.filter-box{


margin-top:50px;


background:


rgba(255,255,255,.85);


backdrop-filter:blur(20px);


padding:45px;


border-radius:30px;


box-shadow:


0 20px 50px rgba(0,0,0,.12);


position:relative;


overflow:hidden;


}





.filter-box:before{


content:"";


position:absolute;


width:300px;


height:300px;


background:#00c6ff;


opacity:.12;


border-radius:50%;


right:-120px;


top:-120px;


}





.filter-box:after{


content:"✨ AI Powered Recommendation";


position:absolute;


right:35px;


top:30px;


background:


linear-gradient(90deg,#0062ff,#00c6ff);


color:white;


padding:10px 22px;


border-radius:30px;


font-size:14px;


font-weight:700;


box-shadow:

0 8px 20px rgba(0,98,255,.3);


}





.filter-box h3{


font-size:36px;


font-weight:800;


color:#0062ff;


position:relative;


}





.filter-box h3 i{


color:#00c6ff;


}







/* ================= FORM ================= */


label{


font-weight:700;


color:#444;


margin-bottom:10px;


}



label i{


color:#0062ff;


}




.form-control,
.form-select{


height:55px;


border-radius:18px;


border:1px solid #ddd;


font-size:16px;


transition:.3s;


}




.form-control:hover,
.form-select:hover{


border-color:#0062ff;


}





.form-control:focus,
.form-select:focus{


border-color:#0062ff;


box-shadow:

0 0 15px rgba(0,98,255,.2);


}






/* ================= AI BUTTON ================= */


.btn-primary{


background:


linear-gradient(90deg,#0062ff,#00c6ff);


border:none;


padding:16px 55px;


border-radius:40px;


font-size:18px;


font-weight:700;


box-shadow:


0 10px 30px rgba(0,98,255,.35);


transition:.4s;


}





.btn-primary:hover{


transform:

translateY(-5px) scale(1.05);


box-shadow:


0 15px 40px rgba(0,98,255,.5);


}






/* ================= RESULT SECTION ================= */


#result{


margin-top:60px;


}





/* ================= DESTINATION CARD ================= */


.card{


border:none;


border-radius:30px;


overflow:hidden;


background:white;


box-shadow:


0 15px 40px rgba(0,0,0,.15);


transition:.4s;


}





.card:hover{


transform:


translateY(-12px);


}





.card img{


height:250px;


object-fit:cover;


}





.card-body{


padding:28px;


}





.card h4{


font-size:26px;


font-weight:800;


color:#0062ff;


}





.card p{


font-size:15px;


line-height:1.6;


}




.card p i{


margin-right:8px;


}





.btn-success{


background:


linear-gradient(90deg,#00b09b,#96c93d);


border:none;


padding:12px 30px;


border-radius:30px;


font-weight:700;


}





.btn-success:hover{


transform:scale(1.05);


}






/* ================= RESPONSIVE ================= */


@media(max-width:768px){


.filter-box{


padding:25px;


}



.filter-box h3{


font-size:26px;


}



.filter-box:after{


display:none;


}



.navbar-brand{


font-size:22px;


}


}




</style>


</head>
<body>


<!-- ================= NAVBAR ================= -->


<nav class="navbar navbar-expand-lg">


<div class="container">


<a class="navbar-brand" href="#">

<i class="fa-solid fa-plane-departure"></i>

Travel AI

</a>



<button class="navbar-toggler bg-light"
data-bs-toggle="collapse"
data-bs-target="#menu">


<span class="navbar-toggler-icon"></span>


</button>




<div class="collapse navbar-collapse" id="menu">


<ul class="navbar-nav ms-auto">


<li class="nav-item">

<a class="nav-link" href="profile.jsp">

<i class="fa-solid fa-user"></i>

Profile

</a>

</li>




<li class="nav-item">

<a class="nav-link" href="bookingHistory.jsp">

<i class="fa-solid fa-ticket"></i>

Bookings

</a>

</li>





<li class="nav-item">

<a class="nav-link" href="favorites.jsp">

<i class="fa-solid fa-heart"></i>

Favorites

</a>

</li>





<li class="nav-item">

<a class="nav-link text-warning" href="logout">

<i class="fa-solid fa-right-from-bracket"></i>

Logout

</a>

</li>



</ul>


</div>


</div>


</nav>





<!-- ================= AI FILTER SECTION ================= -->


<div class="container">



<div class="filter-box">



<h3 class="text-center mb-5">


<i class="fa-solid fa-wand-magic-sparkles"></i>


Find Your Dream Destination


</h3>





<div class="row g-4">





<!-- Budget -->


<div class="col-md-4">


<label>

<i class="fa-solid fa-wallet"></i>

Budget

</label>


<select class="form-select" id="budget">


<option value="">Select Budget</option>


<option value="10000">

Below ₹10,000

</option>


<option value="25000">

₹10,000 - ₹25,000

</option>


<option value="50000">

₹25,000 - ₹50,000

</option>


<option value="100000">

Above ₹50,000

</option>


</select>


</div>








<!-- Travel Type -->


<div class="col-md-4">


<label>


<i class="fa-solid fa-person-walking"></i>


Travel Type


</label>



<select class="form-select" id="type">


<option value="">

Select Travel Type

</option>


<option>

Solo

</option>


<option>

Family

</option>


<option>

Friends

</option>


<option>

Honeymoon

</option>


<option>

Adventure

</option>


</select>


</div>








<!-- Season -->


<div class="col-md-4">


<label>


<i class="fa-solid fa-cloud-sun"></i>


Season


</label>



<select class="form-select" id="season">


<option value="">

Select Season

</option>


<option>

Summer

</option>


<option>

Winter

</option>


<option>

Rainy

</option>


<option>

Spring

</option>



</select>


</div>









<!-- Duration -->


<div class="col-md-4">


<label>


<i class="fa-solid fa-calendar-days"></i>


Trip Duration


</label>



<select class="form-select" id="days">


<option value="">

Select Duration

</option>


<option>

2 Days

</option>


<option>

3 Days

</option>


<option>

5 Days

</option>


<option>

7 Days

</option>


</select>


</div>








<!-- Transportation -->


<div class="col-md-4">


<label>


<i class="fa-solid fa-car"></i>


Transportation


</label>



<select class="form-select" id="transport">


<option value="">

Select Transport

</option>


<option>

Bus

</option>


<option>

Train

</option>


<option>

Flight

</option>


<option>

Car

</option>


</select>


</div>








<!-- Hotel -->


<div class="col-md-4">


<label>


<i class="fa-solid fa-hotel"></i>


Hotel Category


</label>



<select class="form-select" id="hotel">


<option value="">

Select Hotel

</option>


<option>

3 Star

</option>


<option>

4 Star

</option>


<option>

5 Star

</option>


</select>


</div>







<!-- Button -->


<div class="col-md-12 text-center mt-5">


<button 
class="btn btn-primary btn-lg"
onclick="recommend()">



<i class="fa-solid fa-wand-magic-sparkles"></i>


Generate AI Recommendation



</button>


</div>




</div>



</div>



</div>
<!-- ================= RECOMMENDATION RESULT ================= -->


<div class="container">


<div id="result" class="row">


<!-- AI recommended destination cards will load here -->


</div>


</div>





<script>


async function recommend(){



let budget =
document.getElementById("budget").value;


let type =
document.getElementById("type").value;


let season =
document.getElementById("season").value;


let days =
document.getElementById("days").value;


let transport =
document.getElementById("transport").value;


let hotel =
document.getElementById("hotel").value;






let response = await fetch(
"http://localhost:8080/api/recommend",
{


method:"POST",


headers:{


"Content-Type":"application/json"


},


body:JSON.stringify({


budget:budget,


travelType:type,


season:season,


duration:days,


transport:transport,


hotelCategory:hotel


})


});





let data = await response.json();





let html="";





data.forEach(place=>{



html += `



<div class="col-lg-4 col-md-6 mb-4">



<div class="card h-100">



<img src="${place.image}"

class="card-img-top"

alt="Destination Image">





<div class="card-body">



<h4>


<i class="fa-solid fa-location-dot"></i>

${place.destinationName}


</h4>





<p>


<i class="fa-solid fa-wallet text-success"></i>


<strong> Budget :</strong>

₹${place.price}


</p>





<p>


<i class="fa-solid fa-star text-warning"></i>


<strong> Rating :</strong>

${place.rating}


</p>






<p>


${place.description}


</p>







<div class="d-flex justify-content-between align-items-center">



<a href="booking.jsp?id=${place.id}"

class="btn btn-success">


<i class="fa-solid fa-ticket"></i>


Book Now


</a>





<button class="btn btn-outline-danger rounded-pill">


<i class="fa-solid fa-heart"></i>


</button>



</div>





</div>



</div>



</div>



`;



});






document.getElementById("result").innerHTML = html;



}




</script>







<!-- Bootstrap JS -->


<script

src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">

</script>




</body>


</html>