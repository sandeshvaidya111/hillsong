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
.leg2 { l
