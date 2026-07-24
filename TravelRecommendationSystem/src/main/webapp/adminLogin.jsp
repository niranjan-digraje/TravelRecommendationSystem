<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Login | Travel Recommendation System</title>


<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">


<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"
	rel="stylesheet">


<style>
* {
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body {

    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;

    background:linear-gradient(135deg,#001f3f,#0062ff,#00c6ff);

    padding:20px;

    overflow-y:auto;

}


/* Background Circle */

body:before {

    content:"";
    position:absolute;

    width:350px;
    height:350px;

    background:#ffffff30;

    border-radius:50%;

    top:-120px;
    left:-120px;

}


body:after {

    content:"";
    position:absolute;

    width:350px;
    height:350px;

    background:#ffffff25;

    border-radius:50%;

    right:-120px;
    bottom:-120px;

}



/* Card */

.login-card {


    width:430px;

    max-width:100%;


    padding:40px 35px;


    background:rgba(255,255,255,0.94);


    border-radius:25px;


    box-shadow:0 20px 50px rgba(0,0,0,.35);


    backdrop-filter:blur(10px);


    z-index:1;


    animation:show .7s ease;


}



@keyframes show {

from{

    transform:translateY(50px);

    opacity:0;

}


to{

    transform:translateY(0);

    opacity:1;

}

}



/* Logo */


.logo {


height:90px;

width:90px;


margin:auto;


display:flex;

justify-content:center;

align-items:center;


border-radius:50%;


background:linear-gradient(135deg,#0062ff,#00c6ff);


color:white;


font-size:40px;


box-shadow:0 15px 30px #0062ff70;


}




.title {


text-align:center;


margin-top:18px;


font-size:30px;


font-weight:700;


color:#222;


}



.subtitle {


text-align:center;


font-size:14px;


color:#777;


margin-bottom:25px;


}



/* Labels */


label {


font-weight:600;

color:#333;

margin-bottom:7px;


}


/* Input */


.input-group {


height:52px;

}



.input-group-text {


width:52px;


display:flex;

justify-content:center;

align-items:center;


background:#0062ff;


color:white;


border:none;


}



.form-control {


height:52px;


border-left:none;


font-size:15px;


}


.form-control:focus {


border-color:#0062ff;


box-shadow:0 0 10px #0062ff50;


}



/* Eye Button */


.eye-btn {


width:50px;


border:none;


background:white;


color:#0062ff;


}



.eye-btn:hover{

color:#003b99;

}



/* Login Button */


.btn-login {


width:100%;


height:55px;


border:none;


border-radius:30px;


background:linear-gradient(135deg,#0062ff,#00c6ff);


color:white;


font-size:17px;


font-weight:600;


transition:.3s;


}



.btn-login:hover{


transform:translateY(-3px);


}





.forgot {


text-decoration:none;


color:#0062ff;

}



.back-home {


text-align:center;


margin-top:20px;


}



.back-home a {


color:#0062ff;


font-weight:600;


text-decoration:none;


}


.footer-text {


text-align:center;


margin-top:20px;


font-size:13px;


color:#777;


}



/* Mobile Responsive */


@media(max-width:576px){


body{

    padding:15px;

}


.login-card{


    width:100%;


    padding:30px 20px;


    border-radius:20px;


}


.logo{


    height:75px;

    width:75px;

    font-size:32px;


}



.title{


    font-size:24px;


}


.subtitle{


    font-size:13px;


}



.input-group,
.form-control{


    height:48px;


}


.input-group-text{


    width:45px;


}



.btn-login{


    height:50px;

    font-size:15px;


}


.d-flex{


    flex-direction:column;


    gap:12px;


    align-items:flex-start!important;


}


}
</style>


</head>



<body>



	<div class="login-card">



		<div class="logo">

			<i class="fa-solid fa-user-shield"></i>

		</div>




		<h2 class="title">Admin Login</h2>


		<p class="subtitle">Travel Recommendation System Admin Panel</p>




		<form action="adminDashboard.jsp" method="post">



			<div class="mb-3">


				<label> <i class="fa-solid fa-envelope"></i> Email

				</label>


				<div class="input-group">


					<span class="input-group-text"> <i
						class="fa-solid fa-envelope"></i>

					</span> <input type="email" name="email" class="form-control"
						placeholder="Enter Admin Email" required>


				</div>


			</div>







			<div class="mb-3">


				<label> <i class="fa-solid fa-lock"></i> Password

				</label>



				<div class="input-group">


					<span class="input-group-text"> <i class="fa-solid fa-lock"></i>

					</span> <input type="password" id="password" name="password"
						class="form-control" placeholder="Enter Password" required>



					<button type="button" class="eye-btn"
						onclick="togglePassword('password','passIcon')">


						<i id="passIcon" class="fa-solid fa-eye"></i>


					</button>


				</div>


			</div>







			<div class="mb-3">


				<label> <i class="fa-solid fa-shield"></i> Security Code

				</label>



				<div class="input-group">


					<span class="input-group-text"> <i class="fa-solid fa-key"></i>

					</span> <input type="password" id="security" name="security"
						class="form-control" placeholder="Enter Security Code" required>



					<button type="button" class="eye-btn"
						onclick="togglePassword('security','securityIcon')">


						<i id="securityIcon" class="fa-solid fa-eye"></i>


					</button>



				</div>


			</div>






			<div class="d-flex justify-content-between mb-4">


				<div>

					<input type="checkbox"> Remember Me

				</div>


				<a href="#" class="forgot"> Forgot Password? </a>


			</div>







			<button class="btn-login">


				<i class="fa-solid fa-right-to-bracket"></i> Login Dashboard


			</button>




		</form>






		<div class="back-home">


			<a href="index.jsp"> <i class="fa-solid fa-arrow-left"></i> Back
				To Home

			</a>


		</div>





		<div class="footer-text">


			<i class="fa-solid fa-plane"></i> AI Travel Recommendation System


		</div>




	</div>







	<script>
		function togglePassword(inputId, iconId) {

			let input = document.getElementById(inputId);

			let icon = document.getElementById(iconId);

			if (input.type === "password") {

				input.type = "text";

				icon.classList.remove("fa-eye");

				icon.classList.add("fa-eye-slash");

			}

			else {

				input.type = "password";

				icon.classList.remove("fa-eye-slash");

				icon.classList.add("fa-eye");

			}

		}
	</script>



</body>

</html>