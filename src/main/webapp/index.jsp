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

/* Desert scene */
.scene {
    width: 100%;
    height: 100vh;
    background: linear-gradient(#87ceeb 40%, #f7c873 40%, #dba25f);
    position: relative;
}

/* Text */
.text {
    text-align: center;
    padding-top: 20px;
    position: relative;
    z-index: 10;
}
.r1 { color: red; }
.r2 { color: orange; }
.r3 { color: green; }
.r4 { color: blue; }

/* Sun */
.sun {
    position: absolute;
    width: 100px;
    height: 100px;
    background: gold;
    border-radius: 50%;
    top: 50px;
    right: 80px;
}

/* Moving group */
.group {
    position: absolute;
    bottom: 140px;
    right: -400px;
    width: 400px;
    height: 250px;
    animation: travel 14s linear infinite;
}

@keyframes travel {
    from { right: -400px; }
    to   { right: 110%; }
}

/* Camel body */
.camel {
    position: absolute;
    bottom: 0;
    left: 80px;
    width: 180px;
    height: 70px;
    background: #8b5a2b;
    border-radius: 60px;
}

/* Camel humps */
.hump1, .hump2 {
    position: absolute;
    width: 60px;
    height: 50px;
    background: #8b5a2b;
    border-radius: 50%;
    top: -25px;
}
.hump1 { left: 40px; }
.hump2 { left: 90px; }

/* Neck */
.neck {
    position: absolute;
    width: 25px;
    height: 90px;
    background: #8b5a2b;
    left: -10px;
    top: -60px;
    transform: rotate(-15deg);
}

/* Head */
.head {
    position: absolute;
    width: 50px;
    height: 25px;
    background: #8b5a2b;
    left: -35px;
    top: -90px;
    border-radius: 10px;
}

/* Legs */
.leg {
    position: absolute;
    width: 8px;
    height: 80px;
    background: #5a3a1c;
    bottom: -70px;
    animation: walk 0.8s infinite alternate;
}

.leg1 { left: 20px; }
.leg2 { left: 60px; animation-delay: 0.2s; }
.leg3 { left: 110px; }
.leg4 { left: 150px; animation-delay: 0.2s; }

@keyframes walk {
    from { transform: rotate(10deg); }
    to   { transform: rotate(-15deg); }
}

/* Rider */
.rider {
    position: absolute;
    bottom: 50px;
    left: 130px;
    width: 22px;
    height: 40px;
    background: black;
}

/* Rider head */
.rider::before {
    content: "";
    position: absolute;
    top: -20px;
    left: 1px;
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
    left: 10px;
}

/* Flag */
.flag {
    position: absolute;
    top: -70px;
    left: 14px;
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
    animation: wave 0.7s infinite alternate;
}

@keyframes wave {
    from { transform: skewY(0deg); }
    to   { transform: skewY(-12deg); }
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

    <!-- Camel Rider -->
    <div class="group">

        <div class="camel">
            <div class="hump1"></div>
            <div class="hump2"></div>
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
