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

/* Tank group movement with acceleration */
.tank-group {
  position:absolute;
  bottom:60px;
  left:-600px;
  width:500px;
  height:200px;
  animation: moveTank 18s infinite;
}
@keyframes moveTank {
  0%   { left:-600px; }
  30%  { left:15%; }     /* accelerate */
  60%  { left:55%; }     /* cruise */
  100% { left:110%; }    /* exit */
}

/* Tank body */
.tank {
  position:relative;
  width:100%;
  height:100%;
}

/* Tank shadow */
.tank-shadow {
  position:absolute;
  bottom:15px;
  left:40px;
  width:400px;
  height:25px;
  background:rgba(0,0,0,0.4);
  filter: blur(10px);
  border-radius:50%;
}

/* Tank treads */
.tread {
  width:420px;
  height:60px;
  background: linear-gradient(to bottom, #333, #222, #333);
  position: absolute;
  bottom: 0;
  left: 20px;
  border-radius: 30px;
  border: 5px solid #111;
}

.tread-pattern {
  position: absolute;
  width: 100%;
  height: 100%;
  background: repeating-linear-gradient(
    100deg,
    transparent 0 25px,
    #555 25px 30px,
    transparent 30px 55px
  );
  border-radius: 8px;
}

/* Tank hull */
.hull {
  position: absolute;
  width: 380px;
  height: 120px;
  background: linear-gradient(to right, #556B2F, #6B8E23, #556B2F);
  bottom: 40px;
  left: 40px;
  border-radius: 50px 50px 25px 20px;
  border: 4px solid #2F4F2F;
}

/* Turret */
.turret {
  position: absolute;
  width: 180px;
  height: 80px;
  background: linear-gradient(to right, #556B2F, #6B8E23);
  border-radius: 40px;
  bottom: 140px;
  left: 150px;
  border: 2px solid #2F4F2F;
}

/* Gun barrel */
.gun {
  position: absolute;
  width: 200px;
  height: 20px;
  background: linear-gradient(to right, #444, #222, #444);
  border-radius: 10px;
  bottom: 170px;
  left: 280px;
  border: 1px solid #111;
}

/* Gun muzzle */
.muzzle {
  position: absolute;
  width: 25px;
  height: 24px;
  background: linear-gradient(to right, #555, #333);
  border-radius: 0 50% 50% 0;
  bottom: 168px;
  left: 480px;
}

/* Tank hatch */
.hatch {
  position: absolute;
  width: 50px;
  height: 30px;
  background: #2F4F2F;
  border-radius: 10px;
  bottom: 180px;
  left: 200px;
  border: 2px solid #111;
}

/* Tank commander */
.commander {
  position: absolute;
  width: 25px;
  height: 35px;
  background: #444;
  border-radius: 5px;
  bottom: 215px;
  left: 215px;
}

.commander-head {
  position: absolute;
  width: 20px;
  height: 20px;
  background: #333;
  border-radius: 50%;
  bottom: 250px;
  left: 218px;
}

/* Tank wheels */
.wheel {
  width: 42px;
  height: 42px;
  background: #222;
  border-radius: 50%;
  position: absolute;
  bottom: 15px;
  border: 3px solid #111;
}

.wheel::after {
  content: "";
  position: absolute;
  top: 50%;
  left: 50%;
  width: 15px;
  height: 15px;
  background: #555;
  border-radius: 50%;
  transform: translate(-50%, -50%);
}

.wheel-1 { left: 60px; }
.wheel-2 { left: 120px; }
.wheel-3 { left: 180px; }
.wheel-4 { left: 240px; }
.wheel-5 { left: 300px; }
.wheel-6 { left: 360px; }

/* Exhaust */
.exhaust {
  position: absolute;
  width: 30px;
  height: 100px;
  background: linear-gradient(to top, #222, #333);
  border-radius: 15px;
  bottom: 100px;
  left: 30px;
  border: 2px solid #111;
}

/* Smoke effect */
.smoke {
  position: absolute;
  left: 20px;
  bottom: 140px;
  width: 40px;
  height: 160px;
  background: rgba(100, 100, 100, 0.3);
  border-radius: 50%;
  animation: smokePuff 4s infinite;
}

@keyframes smokePuff {
  0% { transform: translateY(0) scale(1); opacity: 0.5; }
  50% { transform: translateY(-20px) scale(1.2); opacity: 0.4; }
  100% { transform: translateY(-40px) scale(1.5); opacity: 0.3; }
}

/* Headlights */
.headlight {
  position: absolute;
  width: 20px;
  height: 20px;
  background: yellow;
  border-radius: 50%;
  bottom: 110px;
  left: 420px;
  box-shadow: 0 0 15px 5px rgba(255, 255, 200, 0.5);
}

/* Flag Pole - attached to tank */
.flag-pole {
  position: absolute;
  width: 5px;
  height: 140px;
  background: linear-gradient(to top, #333, #555, #333);
  left: 130px;
  bottom: 150px;
  border-radius: 2px;
  z-index: 12;
}


/* Flag Container - MOVED TO LEFT SIDE */
.flag-container-left {
  position: absolute;
  left: 105px; /* Changed from 405px to 105px */
  bottom: 200px; /* Same as pole bottom */
  width: 120px;
  height: 80px;
  z-index: 11;
}

/* Flag on LEFT side with proper waving */
.flag-left {
  position: absolute;
  width: 100%;
  height: 100%;
  right: 0; /* Changed from left: 0 to right: 0 */
  top: 0;
  transform-origin: right center; /* Changed from left center to right center */
  animation: waveFlagLeft 2.5s infinite ease-in-out; /* New animation */
  background: linear-gradient(to bottom, 
    #FF9933 0%, 
    #FF9933 33.33%, 
    white 33.33%, 
    white 66.66%, 
    #138808 66.66%, 
    #138808 100%);
  border-radius: 4px 2px 2px 4px; /* Changed border radius */
  box-shadow: -2px 0 5px rgba(0,0,0,0.2); /* Changed shadow direction */
}

/* Different animation for left side flag */
@keyframes waveFlagLeft {
  0% { transform: skewY(0deg) scaleX(1); }
  25% { transform: skewY(-5deg) scaleX(0.95); }
  50% { transform: skewY(0deg) scaleX(0.9); }
  75% { transform: skewY(5deg) scaleX(0.95); }
  100% { transform: skewY(0deg) scaleX(1); }
}

/* Chakra - fixed and visible */
.chakra-container-left {
  position: absolute;
  top: 50%;
  left: 50%;
  width: 24px;
  height: 24px;
  transform: translate(-50%, -50%);
  z-index: 2;
}

.chakra-left {
  position: relative;
  width: 100%;
  height: 100%;
}

.chakra-circle-left {
  position: absolute;
  width: 100%;
  height: 100%;
  border: 2px solid #000080;
  border-radius: 50%;
  background: white;
}

/* Spokes - now visible with proper styling */
.spoke-left {
  position: absolute;
  width: 1.5px;
  height: 50%;
  background: #000080;
  top: 0;
  left: 50%;
  transform-origin: bottom center;
  transform: translateX(-50%) rotate(calc(var(--i) * 15deg));
}



/* Tank movement bounce */
.tank-movement {
  animation: tankBounce 1s infinite alternate ease-in-out;
}

@keyframes tankBounce {
  0% { transform: translateY(0); }
  100% { transform: translateY(5px); }
}

/* Tread movement */
.tread-move {
  animation: treadMove 0.8s linear infinite;
}

@keyframes treadMove {
  from { background-position: 0 0; }
  to { background-position: 55px 0; }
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

  <!-- Palms -->
  <div class="palms">
    <div class="palm" style="left:10%"></div>
    <div class="palm" style="left:25%"></div>
    <div class="palm" style="left:40%"></div>
    <div class="palm" style="left:60%"></div>
    <div class="palm" style="left:80%"></div>
    <div class="palm" style="left:110%"></div>
    <div class="palm" style="left:130%"></div>
    <div class="palm" style="left:150%"></div>
    <div class="palm" style="left:170%"></div>
  </div>

  <!-- Bushes -->
  <div class="bushes">
    <div class="bush" style="left:5%"></div>
    <div class="bush" style="left:15%"></div>
    <div class="bush" style="left:30%"></div>
    <div class="bush" style="left:50%"></div>
    <div class="bush" style="left:65%"></div>
    <div class="bush" style="left:80%"></div>
    <div class="bush" style="left:105%"></div>
    <div class="bush" style="left:120%"></div>
    <div class="bush" style="left:140%"></div>
    <div class="bush" style="left:165%"></div>
  </div>

  <div class="road"></div>

  <!-- Military Tank -->
  <div class="tank-group">
    <div class="tank tank-movement">
      <div class="tank-shadow"></div>
      <div class="tread">
        <div class="tread-pattern tread-move"></div>
      </div>
      
      <div class="hull"></div>
      <div class="turret"></div>
      <div class="gun"></div>
      <div class="muzzle"></div>
      <div class="hatch"></div>
      <div class="commander"></div>
      <div class="commander-head"></div>
      
      <div class="wheel wheel-1"></div>
      <div class="wheel wheel-2"></div>
      <div class="wheel wheel-3"></div>
      <div class="wheel wheel-4"></div>
      <div class="wheel wheel-5"></div>
      <div class="wheel wheel-6"></div>
      
      <div class="exhaust"></div>
      <div class="smoke"></div>
      <div class="headlight"></div>
      
      <!-- Flag Pole -->
      <div class="flag-pole-left"></div>
      
      <!-- Flag Container - Now properly attached to pole -->
      <div class="flag-container-left">
        <div class="flag-left">
          <div class="chakra-container-left">
            <div class="chakra-left">
              <div class="chakra-circle-left"></div>
              <!-- 24 spokes - now properly visible -->
                      <div class="spoke-left" style="--i:0"></div>
              <div class="spoke-left" style="--i:1"></div>
              <div class="spoke-left" style="--i:2"></div>
              <div class="spoke-left" style="--i:3"></div>
              <div class="spoke-left" style="--i:4"></div>
              <div class="spoke-left" style="--i:5"></div>
              <div class="spoke-left" style="--i:6"></div>
              <div class="spoke-left" style="--i:7"></div>
              <div class="spoke-left" style="--i:8"></div>
              <div class="spoke-left" style="--i:9"></div>
              <div class="spoke-left" style="--i:10"></div>
              <div class="spoke-left" style="--i:11"></div>
              <div class="spoke-left" style="--i:12"></div>
              <div class="spoke-left" style="--i:13"></div>
              <div class="spoke-left" style="--i:14"></div>
              <div class="spoke-left" style="--i:15"></div>
              <div class="spoke-left" style="--i:16"></div>
              <div class="spoke-left" style="--i:17"></div>
              <div class="spoke-left" style="--i:18"></div>
              <div class="spoke-left" style="--i:19"></div>
              <div class="spoke-left" style="--i:20"></div>
              <div class="spoke-left" style="--i:21"></div>
              <div class="spoke-left" style="--i:22"></div>
              <div class="spoke-left" style="--i:23"></div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

</div>
</body>
</html>
