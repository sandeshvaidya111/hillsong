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

/* Scene */
.scene {
    width: 100vw;
    height: 100vh;
    background: linear-gradient(#ffb347, #ffd194, #f4a460);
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
    width: 140px;
    height: 140px;
    background: #ffdd55;
    border-radius: 50%;
    position: absolute;
    right: 100px;
    top: 80px;
    box-shadow: 0 0 40px #ffcc00;
}

/* Sand dunes */
.dune {
    position: absolute;
    bottom: 0;
    width: 100%;
    height: 200px;
    background: #d9983e;
    border-radius: 50% 50% 0 0;
}

.dune2 {
    bottom: -40px;
    height: 240px;
    background: #c6862d;
}

/* Rider movement */
.rider {
    position: absolute;
    bottom: 140px;
    right: -250px;
    width: 200px;
    height: 120px;
    animation: ride 12s linear infinite;
    z-index: 5;
}

/* Horse body */
.horse {
    position: absolute;
    bottom: 0;
    left: 40px;
    width: 120px;
    height: 45px;
    background: black;
    border-radius: 60px;
}

/* Horse legs */
.leg {
    position: absolute;
    width: 6px;
    height: 35px;
    background: black;
    bottom: -30px;
}
.leg1 { left: 15px; }
.leg2 { left: 35px; }
.leg3 { left: 80px; }
.leg4 { left: 100px; }

/* Horse neck */
.neck {
    position: absolute;
    width: 35px;
    height: 10px;
    background: black;
    top: -5px;
    left: 95px;
    transform: rotate(-20deg);
}

/* Rider */
.rider-body {
    position: absolute;
    width: 20px;
    height: 35px;
    background: black;
    left: 80px;
    top: -40px;
}

.rider-head {
    position: absolute;
    width: 16px;
    height: 16px;
    background: black;
    border-radius: 50%;
    left: 82px;
    top: -58px;
}

/* Flag pole */
.flagpole {
    position: absolute;
    width: 4px;
    height: 80px;
    background: black;
    left: 92px;
    top: -130px;
}

/* Flag with text */
.flag {
    position: absolute;
    width: 80px;
    height: 35px;
    background: crimson;
    left: 96px;
    top: -130px;
    color: white;
    font-size: 14px;
    font-weight: bold;
    font-family: Arial, sans-serif;
    display: flex;
    align-items: center;
    justify-content: center;
    clip-path: polygon(0 0, 100% 50%, 0 100%);
    animation: wave 1s ease-in-out infinite;
}

/* Flag waving */
@keyframes wave {
    0%, 100% { transform: skewY(0deg); }
    50% { transform: skewY(-8deg); }
}

/* Rider movement */
@keyframes ride {
    from { right: -250px; }
    to   { right: 110%; }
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

    <div class="dune"></div>
    <div class="dune dune2"></div>

    <!-- Rider -->
    <div class="rider">
        <div class="horse">
            <div class="leg leg1"></div>
            <div class="leg leg2"></div>
            <div class="leg leg3"></div>
            <div class="leg leg4"></div>
            <div class="neck"></div>
        </div>

        <div class="rider-body"></div>
        <div class="rider-head"></div>
        <div class="flagpole"></div>
        <div class="flag">Sandesh</div>
    </div>

</div>
</body>
</html>
