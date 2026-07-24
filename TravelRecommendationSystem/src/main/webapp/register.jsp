<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Register | Travel Recommendation System</title>


<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">


<!-- Font Awesome -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


<!-- Google Font -->
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap"
	rel="stylesheet">


<style>
* {
	font-family: 'Poppins', sans-serif;
}

body {
	min-height: 100vh;
	background: linear-gradient(135deg, rgba(13, 110, 253, .9),
		rgba(32, 201, 151, .9)),
		url("https://images.unsplash.com/photo-1500530855697-b586d89ba3ee");
	background-size: cover;
	background-position: center;
	display: flex;
	align-items: center;
}

.register-box {
	width: 100%;
	max-width: 750px;
	margin: 40px auto;
	padding: 40px;
	background: rgba(255, 255, 255, 0.15);
	backdrop-filter: blur(15px);
	border-radius: 25px;
	border: 1px solid rgba(255, 255, 255, .3);
	box-shadow: 0 20px 40px rgba(0, 0, 0, .25);
	color: white;
}

.logo {
	width: 90px;
	height: 90px;
	margin: auto;
	display: flex;
	justify-content: center;
	align-items: center;
	border-radius: 50%;
	background: white;
	color: #0d6efd;
	font-size: 45px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .2);
}

h2 {
	text-align: center;
	margin-top: 20px;
	font-weight: 700;
	color: white;
}

label {
	font-weight: 600;
}

.form-control, .form-select {
	height: 52px;
	border-radius: 12px;
	border: none;
	padding-left: 15px;
}

textarea {
	border-radius: 12px !important;
}

.form-control:focus, .form-select:focus {
	box-shadow: 0 0 0 3px rgba(255, 255, 255, .3);
}

.input-group-text {
	background: white;
	border: none;
	color: #0d6efd;
	border-radius: 12px 0 0 12px;
}

.btn-register {
	width: 100%;
	height: 55px;
	border-radius: 30px;
	font-size: 18px;
	font-weight: 600;
	background: #00c853;
	border: none;
	transition: .3s;
}

.btn-register:hover {
	transform: translateY(-3px);
	background: #00a844;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .3);
}

a {
	color: white;
	font-weight: 600;
}

a:hover {
	text-decoration: underline;
}

#message {
	display: none;
}

.travel-icon {
	position: absolute;
	font-size: 40px;
	color: white;
	opacity: .3;
	animation: float 5s infinite;
}

.icon1 {
	top: 10%;
	left: 10%;
}

.icon2 {
	bottom: 15%;
	right: 10%;
}

@
keyframes float { 0%,100%{
	transform: translateY(0);
}
50
%
{
transform
:
translateY(
-25px
);
}
}
</style>

</head>


<body>


	<i class="fa-solid fa-plane travel-icon icon1"></i>

	<i class="fa-solid fa-earth-americas travel-icon icon2"></i>



	<div class="container">


		<div class="register-box">


			<div class="logo">

				<i class="fa-solid fa-user-plus"></i>

			</div>


			<h2>Create Your Travel Account</h2>


			<div id="message" class="alert"></div>



			<div class="row">



				<div class="col-md-6 mb-3">

					<label>Full Name</label>

					<div class="input-group">

						<span class="input-group-text"> <i class="fa-solid fa-user"></i>
						</span> <input type="text" id="name" class="form-control"
							placeholder="Enter Full Name">

					</div>

				</div>




				<div class="col-md-6 mb-3">

					<label>Email</label>

					<div class="input-group">

						<span class="input-group-text"> <i
							class="fa-solid fa-envelope"></i>
						</span> <input type="email" id="email" class="form-control"
							placeholder="Enter Email">


					</div>

				</div>




				<div class="col-md-6 mb-3">

					<label>Mobile Number</label>


					<div class="input-group">

						<span class="input-group-text"> <i
							class="fa-solid fa-phone"></i>
						</span> <input type="text" id="mobile" class="form-control"
							placeholder="Mobile Number">


					</div>


				</div>




				<div class="col-md-6 mb-3">


					<label>Gender</label> <select id="gender" class="form-select">


						<option value="">Select Gender</option>

						<option>Male</option>

						<option>Female</option>

						<option>Other</option>


					</select>


				</div>





				<div class="col-md-6 mb-3">


					<label>Password</label> <input type="password" id="password"
						class="form-control" placeholder="Create Password">


				</div>




				<div class="col-md-6 mb-3">


					<label>Confirm Password</label> <input type="password"
						id="confirmPassword" class="form-control"
						placeholder="Confirm Password">


				</div>





				<div class="col-12 mb-3">


					<label>Address</label>


					<textarea id="address" class="form-control" rows="3"
						placeholder="Enter Address"></textarea>


				</div>



			</div>




			<button class="btn btn-register" onclick="registerUser()">


				<i class="fa-solid fa-paper-plane"></i> Create Account


			</button>




			<div class="text-center mt-4">


				Already have an account? <a href="login.jsp"> Login Here </a>


			</div>



			<div class="text-center mt-2">


				<a href="index.jsp"> <i class="fa-solid fa-arrow-left"></i> Back
					To Home

				</a>


			</div>



		</div>


	</div>




	<script>


async function registerUser(){


let name=document.getElementById("name").value;

let email=document.getElementById("email").value;

let mobile=document.getElementById("mobile").value;

let gender=document.getElementById("gender").value;

let password=document.getElementById("password").value;

let confirmPassword=document.getElementById("confirmPassword").value;

let address=document.getElementById("address").value;



if(!name || !email || !mobile || !gender || !password || !confirmPassword || !address){

showMessage("Please fill all fields","alert-danger");

return;

}



if(password!==confirmPassword){

showMessage("Password does not match","alert-danger");

return;

}



let user={

name,
email,
mobile,
gender,
password,
address

};



try{


let response=await fetch("http://localhost:8080/api/register",{


method:"POST",

headers:{

"Content-Type":"application/json"

},

body:JSON.stringify(user)


});



if(response.ok){


showMessage("Registration Successful","alert-success");


setTimeout(()=>{


window.location.href="login";


},1500);


}

else{


showMessage("Registration Failed","alert-danger");


}



}

catch(e){


showMessage("Server Connection Failed","alert-danger");


}



}




function showMessage(msg,type){


let box=document.getElementById("message");


box.style.display="block";

box.className="alert "+type;

box.innerHTML=msg;


}



</script>



</body>

</html>