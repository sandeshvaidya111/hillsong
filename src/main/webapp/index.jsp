<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Tomcat Deployment</title>

<style>
body { margin:0; overflow:hidden; font-family:Arial; }

/* Scene */
.scene {
  width:100%;
  height:100vh;
  background:linear-gradient(#87ceeb 60%, #f4c27a 60%);
  position:relative;
  overflow:hidden;
}

/* Text */
.text { text-align:center; padding-top:20px; z-index:10; position:relative;}
.r1{color:red;} .r2{color:orange;} .r3{color:green;} .r4{color:blue;}

/* Sun */
.sun { width:90px;height:90px;background:gold;border-radius:50%;position:absolute;top:40px;right:80px; }

/* Parallax dunes */
.dunes {
  position:absolute;
  bottom:40%;
  width:200%;
  height:200px;
  background:radial-gradient(circle at 20% 80%, #e6b96d 40%, transparent 41%),
             radial-gradient(circle at 60% 80%, #e0ae5c 40%, transparent 41%),
             radial-gradient(circle at 90% 80%, #dba854 40%, transparent 41%);
  animation: dunesMove 40s linear infinite;
  opacity:0.6;
}
@keyframes dunesMove {
  from { transform: translateX(0); }
  to   { transform: translateX(-50%); }
}

/* Road */
.road {
  position:absolute;
  bottom:0;
  width:200%;
  height:100px;
  background: repeating-linear-gradient(
    90deg,
    #444 0 40px,
    #555 40px 80px
  );
  animation: roadMove 2s linear infinite;
}
@keyframes roadMove {
  from { transform: translateX(0); }
  to   { transform: translateX(-50%); }
}
/* Palm trees layer (parallax - slow) */
.palms {
  position:absolute;
  bottom:140px;
  width:200%;
  height:200px;
  pointer-events:none;
  animation: palmsMove 60s linear infinite;
}

@keyframes palmsMove {
  from { transform: translateX(0); }
  to   { transform: translateX(-50%); }
}

.palm {
  position:absolute;
  bottom:0;
  width:6px;
  height:60px;
  background:#5b3a1e;
}
.palm::before {
  content:"";
  position:absolute;
  top:-25px;
  left:-25px;
  width:60px;
  height:40px;
  border-radius:50%;
  background:radial-gradient(circle, #2f7d32 40%, transparent 42%);
}

/* Bushes layer (fast, tied to road motion) */
.bushes {
  position:absolute;
  bottom:90px;
  width:200%;
  height:80px;
  animation: bushesMove 2s linear infinite;
}

@keyframes bushesMove {
  from { transform: translateX(0); }
  to   { transform: translateX(-50%); }
}

.bush {
  position:absolute;
  bottom:0;
  width:50px;
  height:25px;
  background:#2e6b2e;
  border-radius:50%;
}

/* Bike group movement with acceleration */
.bike-group {
  position:absolute;
  bottom:80px;
  left:-400px;
  width:420px;
  height:220px;
  animation: moveBike 14s infinite;
}
@keyframes moveBike {
  0%   { left:-420px; }
  30%  { left:20%; }     /* accelerate */
  60%  { left:60%; }     /* cruise */
  100% { left:110%; }    /* exit */
}

/* Suspension */
.bike { position:relative; width:100%; height:100%; animation:bounce .5s infinite alternate ease-in-out; }
@keyframes bounce { to { transform: translateY(6px); } }

/* Shadow */
.shadow {
  position:absolute;
  bottom:10px;
  left:60px;
  width:300px;
  height:20px;
  background:rgba(0,0,0,0.3);
  filter: blur(8px);
  border-radius:50%;
}

/* Wheels */
.wheel {
  width:70px;height:70px;border:5px solid black;border-radius:50%;
  position:absolute;bottom:0;
  animation: spin .4s linear infinite;
}
.wheel.back { left:70px; }
.wheel.front { left:280px; }
@keyframes spin { to { transform: rotate(360deg); } }
.wheel::after,.wheel::before{
  content:"";position:absolute;top:50%;left:50%;background:black;
}
.wheel::after{width:2px;height:100%;transform:translate(-50%,-50%);}
.wheel::before{width:100%;height:2px;transform:translate(-50%,-50%);}

/* Body */
.frame{position:absolute;left:120px;bottom:50px;width:200px;height:6px;background:black;}
.tank{position:absolute;left:190px;bottom:80px;width:70px;height:35px;background:crimson;border-radius:10px;}
.seat{position:absolute;left:160px;bottom:90px;width:50px;height:10px;background:#222;}
.backseat{position:absolute;left:120px;bottom:95px;width:45px;height:10px;background:#444;}
.handle{position:absolute;left:310px;bottom:120px;width:35px;height:4px;background:black;}

/* Headlight beam */
.headlight {
  position:absolute;left:350px;bottom:115px;
  width:18px;height:18px;background:yellow;border-radius:50%;
}
.beam {
  position:absolute;
  left:360px;
  bottom:100px;
  width:200px;
  height:120px;
  background:linear-gradient(to right, rgba(255,255,200,0.4), transparent);
  clip-path: polygon(0 40%, 100% 0, 100% 100%);
}

/* Rider */
.rider {
    position: absolute;
    bottom: 90px;
    left: 70px;
}

/* Helmet */
.helmet {
    width: 22px;
    height: 22px;
    background: #222;
    border-radius: 50%;
    position: absolute;
    top: -45px;
    left: 10px;
}

/* Body */
.torso {
    width: 30px;
    height: 40px;
    background: #444;
    border-radius: 10px;
    position: absolute;
    top: -25px;
    left: 5px;
    transform: rotate(-10deg);
}

/* Arms */
.arm {
    width: 28px;
    height: 6px;
    background: #333;
    border-radius: 5px;
    position: absolute;
    top: -10px;
}

.front-arm {
    left: 25px;
    transform: rotate(10deg);
}

.back-arm {
    left: -10px;
    transform: rotate(-30deg);
}

/* Legs */
.leg {
    width: 35px;
    height: 6px;
    background: #222;
    border-radius: 5px;
    position: absolute;
    top: 5px;
}

.front-leg {
    left: 20px;
    transform: rotate(20deg);
}

.back-leg {
    left: -5px;
    transform: rotate(-20deg);
}


/* Flag */
/* Flag pole (rod fixed to bike) */
.flag-pole {
    position: absolute;
    width: 4px;
    height: 120px;
    background: #333;
    left: 130px;     /* adjust according to your rider position */
    bottom: 140px;
    border-radius: 2px;
    z-index: 12;
}

/* Flag cloth */
.flag {
    position: absolute;
    width: 120px;
    height: 60px;

    left: 134px;     /* starts exactly from pole */
    bottom: 180px;

    display: flex;
    flex-direction: column;

    transform-origin: left center;
    animation: flagWave 0.8s ease-in-out infinite;

    /* slight cloth curve */
    border-radius: 2px;
    clip-path: polygon(0 0, 95% 0, 100% 50%, 95% 100%, 0 100%);
    z-index: 11;
}

/* Stripes */
.stripe { flex: 1; }
.saffron { background: #FF9933; }
.white   { background: white; position: relative; }
.green   { background: #138808; }

/* Ashoka Chakra */
.chakra {
    position: absolute;
    width: 18px;
    height: 18px;
    border: 2px solid #000080;
    border-radius: 50%;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
}

/* Cloth waving */
@keyframes flagWave {
    0%,100% { transform: skewY(0deg) rotate(0deg); }
    50%     { transform: skewY(10deg) rotate(-2deg); }
}

/* Exhaust heat */
.heat {
  position:absolute;
  left:40px;
  bottom:90px;
  width:60px;
  height:30px;
  background:rgba(255,255,255,0.1);
  filter: blur(8px);
  animation: heat 1s infinite alternate;
}
@keyframes heat {
  from { transform: translateX(0); }
  to   { transform: translateX(-10px); }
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
  <div class="dunes"></div>
<!-- Palm trees -->
<div class="palms">
  <div class="palm" style="left:10%"></div>
  <div class="palm" style="left:25%"></div>
  <div class="palm" style="left:40%"></div>
  <div class="palm" style="left:60%"></div>
  <div class="palm" style="left:80%"></div>

  <!-- repeated for seamless loop -->
  <div class="palm" style="left:110%"></div>
  <div class="palm" style="left:130%"></div>
  <div class="palm" style="left:150%"></div>
  <div class="palm" style="left:170%"></div>
</div>

<!-- Bushes near road -->
<div class="bushes">
  <div class="bush" style="left:5%"></div>
  <div class="bush" style="left:15%"></div>
  <div class="bush" style="left:30%"></div>
  <div class="bush" style="left:50%"></div>
  <div class="bush" style="left:65%"></div>
  <div class="bush" style="left:80%"></div>

  <!-- repeat -->
  <div class="bush" style="left:105%"></div>
  <div class="bush" style="left:120%"></div>
  <div class="bush" style="left:140%"></div>
  <div class="bush" style="left:165%"></div>
</div>

  <div class="road"></div>

  <div class="bike-group">
    <div class="bike">

      <div class="shadow"></div>

      <div class="wheel back"></div>
      <div class="wheel front"></div>
      <div class="flag-pole"></div>

<div class="flag">
    <div class="stripe saffron"></div>
    <div class="stripe white">
        <div class="chakra"></div>
    </div>
    <div class="stripe green"></div>
</div>

      <div class="frame"></div>
      <div class="tank"></div>
      <div class="seat"></div>
      <div class="backseat"></div>
      <div class="handle"></div>

      <div class="headlight"></div>
      <div class="beam"></div>

     <div class="rider">
  <div class="helmet"></div>
  <div class="torso"></div>
  <div class="arm front-arm"></div>
  <div class="arm back-arm"></div>
  <div class="leg front-leg"></div>
  <div class="leg back-leg"></div>
</div>


      <div class="flag-pole"></div>
      <div class="flag">
    <div class="saffron"></div>
    <div class="white">Sandesh</div>
    <div class="green"></div>
</div>


      <div class="heat"></div>

    </div>
  </div>

</div>
</body>
</html>
