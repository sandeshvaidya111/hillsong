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
    width: 100%;
    height: 100vh;
    background: linear-gradient(#87ceeb 60%, #f4c27a 60%);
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

/* Bike moving group */
.bike-group {
    position: absolute;
    bottom: 100px;
    right: -300px;
    width: 300px;
    height: 150px;
    animation: moveBike 10s linear infinite;
}

@keyframes moveBike {
    from { right: -300px; }
    to   { right: 110%; }
}

/* Wheels */
.wheel {
    position: absolute;
    width: 60px;
    height: 60px;
    border: 6px solid black;
    border-radius: 50%;
    animation: spin 0.6s linear infinite;
}

.wheel.front { left: 200px; bottom: 0; }
.wheel.back  { left: 50px;  bottom: 0; }

@keyframes spin {
    from { transform: rotate(0deg); }
    to   { transform: rotate(360deg); }
}

/* Bike body */
.body {
    position: absolute;
    left: 80px;
    bottom: 40px;
    width: 140px;
    height: 20px;
    background: black;
    border-radius: 10px;
}

.tank {
    position: absolute;
    left: 120px;
    bottom: 60px;
    width: 60px;
    height: 30px;
    background: crimson;
    border-radius: 10px;
}

/* Handle */
.handle {
    position: absolute;
    left: 185px;
    bottom: 90px;
    width: 30px;
    height: 4px;
    background: black;
}

/* Seat */
.seat {
    position: absolute;
    left: 95px;
    bottom: 70px;
    width: 40px;
    height: 10px;
    background: #333;
}

/* Rider */
.rider {
    position: absolute;
    left: 105px;
    bottom: 100px;
    width: 20px;
    height: 40px;
    background: black;
}

.rider::before {
    content: "";
    position: absolute;
    top: -20px;
    left: 0;
    width: 20px;
    height: 20px;
    background: black;
    border-radius: 50%;
}

/* Exhaust */
.exhaust {
    position: absolute;
    left: 30px;
    bottom: 60px;
    width: 20px;
    height: 5px;
    background: gray;
}

/* Smoke */
.smoke {
    position: absolute;
    left: 10px;
    bottom: 60px;
    width: 15px;
    height: 15px;
    background: rgba(200,200,200,0.7);
    border-radius: 50%;
    animation: smoke 2s infinite;
}

.smoke2 { animation-delay: 0.5s; }
.smoke3 { animation-delay: 1s; }

@keyframes smoke {
    from { transform: translateX(0) translateY(0) scale(1); opacity: 1; }
    to   { transform: translateX(-80px) translateY(-40px) scale(2); opacity: 0; }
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

    <!-- Motorcycle -->
    <div class="bike-group">

        <div class="wheel back"></div>
        <div class="wheel front"></div>

        <div class="body"></div>
        <div class="tank"></div>
        <div class="seat"></div>
        <div class="handle"></div>

        <div class="rider"></div>

        <div class="exhaust"></div>
        <div class="smoke"></div>
        <div class="smoke smoke2"></div>
        <div class="smoke smoke3"></div>
    </div>

</div>
</body>
</html>
