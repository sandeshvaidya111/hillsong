<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Tomcat Deployment</title>

<style>
body {
    margin: 0;
    overflow: hidden;
    font-family: Arial, sans-serif;
}

/* Desert background */
.scene {
    width: 100%;
    height: 100vh;
    background: linear-gradient(#87ceeb 40%, #f4a460 40%, #d28b5c);
    position: relative;
}

/* Text */
.text {
    text-align: center;
    padding-top: 20px;
    z-index: 10;
    position: relative;
}

.r1 { color: red; }
.r2 { color: orange; }
.r3 { color: green; }
.r4 { color: blue; }

/* Sun */
.sun {
    width: 100px;
    height: 100px;
    background: gold;
    border-radius: 50%;
    position: absolute;
    right: 80px;
    top: 60px;
}

/* Rider group moves */
.rider-group {
    position: absolute;
    bottom: 140px;
    right: -300px;
    width: 300px;
    height: 200px;
    animation: ride 12s linear infinite;
}

@keyframes ride {
    from { right: -300px; }
    to   { right: 110%; }
}

/* Horse body */
.horse {
    position: absolute;
    bottom: 0;
    left: 60px;
    width: 140px;
    height: 60px;
    background: #4b2e1e;
    border-radius: 40px;
}

/* Horse neck */
.neck {
    position: absolute;
    left: -20px;
    top: -30px;
    width: 30px;
    height: 50px;
    background: #4b2e1e;
    transform: rotate(-20deg);
}

/* Horse head */
.head {
    position: absolute;
    left: -45px;
    top: -50px;
    width: 50px;
    height: 30px;
    background: #4b2e1e;
    border-radius: 10px;
}

/* Legs */
.leg {
    position: absolute;
    width: 8px;
    height: 60px;
    background: #2a160d;
    bottom: -50px;
    animation: run 0.6s infinite alternate;
}

.leg1 { left: 20px; }
.leg2 { left: 50px; animation-delay: .2s; }
.leg3 { left: 90px; }
.leg4 { left: 120px; animation-delay: .2s; }

@keyframes run {
    from { transform: rotate(20deg); }
    to   { transform: rotate(-20deg); }
}

/* Rider body */
.rider {
    position: absolute;
    bottom: 50px;
    left: 90px;
    width: 25px;
    height: 40px;
    background: black;
}

/* Rider head */
.rider::before {
    content: "";
    position: absolute;
    top: -20px;
    left: 2px;
    width: 20px;
    height: 20px;
    background: black;
    border-radius: 50%;
}

/* Flag pole */
.pole {
    position: absolute;
    width: 3px;
    height: 80px;
    background: black;
    top: -80px;
    left: 12px;
}

/* Flag */
.flag {
    position: absolute;
    top: -70px;
    left: 15px;
    width: 80px;
    height: 35px;
    background: crimson;
    color: white;
    font-size: 12px;
    font-weight: bold;
    display: flex;
    align-items: center;
    justify-content: center;
    clip-path: polygon(0 0, 100% 50%, 0 100%);
    animation: wave 0.8s infinite alternate;
}

@keyframes wave {
    from { transform: skewY(0deg); }
    to   { transform: skewY(-10deg); }
}
</style>
</head>

<body>
<div class="scene">

    <div class="text">
        <h1 class="r1">Hi Sandesh</h1>
        <h1 class="r2">Welcome to web, I'm Tomcat</h1>
        <h1 class="r3">You have successfully deployed your application</h1>
        <h1 class="r4">Congratulations</h1>
    </div>

    <div class="sun"></div>

    <!-- Rider + Horse -->
    <div class="rider-group">

        <div class="horse">
            <div class="neck"></div>
            <div class="head"></div>

            <div class="leg leg1"></div>
            <div class="leg leg2"></div>
            <div class="leg leg3"></div>
            <div class="leg leg4"></div>
        </div>

        <div class="rider">
            <div class="pole"></div>
            <div class="flag">Sandesh</div>
        </div>

    </div>

</div>
</body>
</html>
