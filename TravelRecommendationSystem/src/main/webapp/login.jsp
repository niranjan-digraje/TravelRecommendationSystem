<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login | Travel Recommendation System</title>


<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">


<!-- Font Awesome -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


<!-- Google Font -->
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">


<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	height: 100vh;
	background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)),
		url("https://images.unsplash.com/photo-1500530855697-b586d89ba3ee");
	background-size: cover;
	background-position: center;
	display: flex;
	justify-content: center;
	align-items: center;
	font-family: 'Poppins', sans-serif;
}

/* Login Card */
.login-box {
	width: 430px;
	padding: 40px;
	border-radius: 25px;
	background: rgba(255, 255, 255, 0.15);
	backdrop-filter: blur(15px);
	border: 1px solid rgba(255, 255, 255, 0.3);
	box-shadow: 0 15px 35px rgba(0, 0, 0, .4);
	color: white;
	animation: slide 0.8s ease;
}

@
keyframes slide {from { transform:translateY(-50px);
	opacity: 0;
}

to {
	transform: translateY(0);
	opacity: 1;
}

}

/* Logo */
.logo {
	width: 90px;
	height: 90px;
	margin: auto;
	display: flex;
	align-items: center;
	justify-content: center;
	background: white;
	border-radius: 50%;
	font-size: 45px;
	color: #0d6efd;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .3);
}

/* Heading */
h2 {
	text-align: center;
	margin-top: 20px;
	font-weight: 700;
	letter-spacing: 1px;
}

/* Input */
.input-box {
	position: relative;
}

.input-box i {
	position: absolute;
	top: 15px;
	left: 15px;
	color: #0d6efd;
}

.form-control {
	height: 50px;
	padding-left: 45px;
	border-radius: 30px;
	border: none;
}

.form-control:focus {
	box-shadow: 0 0 10px #20c997;
}

/* Button */
.btn-login {
	height: 52px;
	width: 100%;
	border-radius: 30px;
	background: linear-gradient(45deg, #0d6efd, #20c997);
	border: none;
	font-size: 18px;
	font-weight: 600;
	transition: .4s;
}

.btn-login:hover {
	transform: translateY(-3px);
	box-shadow: 0 10px 25px rgba(0, 0, 0, .4);
}

a {
	color: #ffe082;
	font-weight: 500;
	text-decoration: none;
}

a:hover {
	color: white;
}

/* Alert */
#message {
	display: none;
	border-radius: 15px;
}

.back-home {
	margin-top: 15px;
}
</style>


</head>



<body>


	<div class="login-box">


		<div class="logo">

			<i class="fa-solid fa-earth-americas"></i>

		</div>



		<h2>Welcome Back Traveller</h2>


		<p class="text-center">Login to explore your dream destinations</p>



		<div id="message" class="alert"></div>



		<div class="mb-3 input-box">


			<i class="fa-solid fa-envelope"></i> <input type="email" id="email"
				class="form-control" placeholder="Enter Email">


		</div>



		<div class="mb-3 input-box">


			<i class="fa-solid fa-lock"></i> <input type="password" id="password"
				class="form-control" placeholder="Enter Password">


		</div>




		<button class="btn btn-primary btn-login" onclick="loginUser()">
		
			<a href="recommendation.jsp">Login</a>

			


		</button>




		<div class="text-center mt-4">


			Don't have an account? <a href="register.jsp"> Register Here </a>


		</div>



		<div class="text-center back-home">


			<a href="index.jsp"> <i class="fa-solid fa-arrow-left"></i> Back
				To Home

			</a>


		</div>



	</div>





	<script>


async function loginUser(){


let email=document.getElementById("email").value;

let password=document.getElementById("password").value;



if(email==="" || password===""){


showMessage(
"Please fill all fields",
"alert-danger"
);


return;


}



let user={

email:email,

password:password

};



try{


let response=await fetch(
"http://localhost:8080/api/login",
{


method:"POST",


headers:{

"Content-Type":"application/json"

},


body:JSON.stringify(user)


});




if(response.ok){


showMessage(
"Login Successful",
"alert-success"
);



setTimeout(()=>{


window.location.href="recommendation";


},1000);



}

else{


showMessage(
"Invalid Email or Password",
"alert-danger"
);


}



}

catch(error){


showMessage(
"Server Connection Failed",
"alert-danger"
);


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