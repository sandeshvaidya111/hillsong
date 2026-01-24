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
    box-shadow: 0 0 40
