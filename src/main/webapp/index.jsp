<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Tomcat Deployment</title>

<style>
body { margin:0; overflow:hidden; font-family:Arial; }

.scene {
  width:100%;
  height:100vh;
  background:linear-gradient(#87ceeb 65%, #f4c27a 65%);
  position:relative;
}

/* Text */
.text { text-align:center; padding-top:20px; z-index:10; position:relative;}
.r1{color:red;} .r2{color:orange;} .r3{color:green;} .r4{color:blue;}

/* Sun */
.sun { width:90px;height:90px;background:gold;border-radius:50%;position:absolute;top:40px;right:80px; }

/* Bike movement */
.bike-group {
  position:absolute;
  bottom:110px;
  right:-400px;
  width:400px;
  height:200px;
  animation: moveBike 12s linear infinite;
}

@keyframes moveBike {
  from { right:-400px; }
  to   { right:110%; }
}

/* Bounce (suspension) */
.bike {
  position:relative;
  width:100%;
  height:100%;
  animation: bounce 0.6s infinite alternate ease-in-out;
}

@keyframes bounce {
  from { transform: translateY(0); }
  to   { transform: translateY(6px); }
}

/* Wheels */
.wheel {
  width:70px;height:70px;border:5px solid black;border-radius:50%;
  position:absolute;bottom:0;
  animation: spin 0.5s linear infinite;
}

.wheel.back { left:60px; }
.wheel.front { left:250px; }

@keyframes spin { to { transform: rotate(360deg); } }

/* Spokes */
.wheel::after {
  content:"";
  position:absolute;
  top:50%;left:50%;
  width:2px;height:100%;
  background:black;
  transform:translate(-50%,-50%);
}
.wheel::before {
  content:"";
  position:absolute;
  top:50%;left:50%;
  width:100%;height:2px;
  background:black;
  transform:translate(-50%,-50%);
}

/* Frame */
.frame { position:absolute; left:100px; bottom:50px; width:200px; height:6px; background:black; }
.tank { position:absolute; left:160px; bottom:80px; width:70px; height:35px; background:crimson; border-radius:10px; }
.seat { position:absolute; left:130px; bottom:85px; width:50px; height:10px; background:#333; }

/* Chain */
.chain {
  position:absolute;
  left:80px;
  bottom:40px;
  width:170px;
  height:3px;
  background: repeating-linear-gradient(90deg, #555 0 10px, #999 10px 20px);
  animation: chainMove 0.2s linear infinite;
}
@keyframes chainMove {
  from { background-position:0 0; }
  to   { background-position:40px 0; }
}

/* Handle */
.handle { position:absolute; left:270px; bottom:110px; width:30px; height:4px; background:black; }

/* Rider (leaning) */
.rider {
  position:absolute;
  left:150px;
  bottom:115px;
  width:20px;
  height:45px;
  background:black;
  transform: rotate(-15deg);
}
.rider::before {
  content:"";
  position:absolute;
  top:-20px;
  left:0;
  width:20px;height:20px;border-radius:50%;background:black;
}

/* Dust */
.dust {
  position:absolute;
  left:30px;
  bottom:20px;
  width:10px;height:10px;
  background:rgba(180,140,90,0.6);
  border-radius:50%;
  animation:dust 2s infinite;
}
.dust2{animation-delay:.5s}
.dust3{animation-delay:1s}

@keyframes dust {
  from { transform:translateX(0) scale(1); opacity:1;}
  to   { transform:translateX(-120px) translateY(-20px) scale(2); opacity:0;}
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

  <div class="bike-group">
    <div class="bike">

      <div class="wheel back"></div>
      <div class="wheel front"></div>

      <div class="frame"></div>
      <div class="tank"></div>
      <div class="seat"></div>
      <div class="handle"></div>
      <div class="chain"></div>

      <div class="rider"></div>

      <div class="dust"></div>
      <div class="dust dust2"></div>
      <div class="dust dust3"></div>

    </div>
  </div>

</div>
</body>
</html>
