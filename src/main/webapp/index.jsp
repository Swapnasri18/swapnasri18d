
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MAHANVI🔥</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    height: 100vh;
    overflow: hidden;
    display: flex;
    justify-content: center;
    align-items: center;
    background: radial-gradient(
        circle at bottom,
        #8b1600,
        #350700,
        #080000
    );
    font-family: Arial, sans-serif;
}

/* Fire background */
.fire {
    position: absolute;
    bottom: -100px;
    width: 100%;
    height: 80%;
    background:
        radial-gradient(ellipse at bottom,
        #ffea00 0%,
        #ff6500 25%,
        #d90000 50%,
        transparent 75%);
    filter: blur(35px);
    animation: flames 2s infinite alternate;
}

@keyframes flames {
    0% {
        transform: scaleY(0.8) scaleX(1);
        opacity: 0.7;
    }
    100% {
        transform: scaleY(1.3) scaleX(1.1);
        opacity: 1;
    }
}

/* Name styling */
h1 {
    z-index: 2;
    font-size: clamp(55px, 13vw, 130px);
    font-weight: 900;
    letter-spacing: 10px;
    color: #fff;
    text-align: center;
    background: linear-gradient(
        180deg,
        #fff9a0,
        #ffcc00,
        #ff5500,
        #ff0000
    );
    background-clip: text;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;

    filter:
        drop-shadow(0 0 10px #ffea00)
        drop-shadow(0 0 25px #ff4500)
        drop-shadow(0 0 50px #ff0000);

    animation: fireText 1s infinite alternate;
}

@keyframes fireText {
    from {
        transform: scale(1);
        filter: drop-shadow(0 0 15px orange)
                drop-shadow(0 0 25px red);
    }
    to {
        transform: scale(1.05);
        filter: drop-shadow(0 0 30px yellow)
                drop-shadow(0 0 60px orangered);
    }
}

/* Flying sparks */
.spark {
    position: absolute;
    bottom: -10px;
    width: 5px;
    height: 5px;
    border-radius: 50%;
    background: #ffec00;
    box-shadow: 0 0 12px orange;
    animation: rise 3s linear infinite;
}

@keyframes rise {
    0% {
        transform: translateY(0) scale(1);
        opacity: 1;
    }
    100% {
        transform: translateY(-100vh) scale(0);
        opacity: 0;
    }
}

.subtitle {
    position: absolute;
    top: 62%;
    z-index: 2;
    color: #ffcc55;
    font-size: 16px;
    letter-spacing: 7px;
    text-shadow: 0 0 15px red;
}
</style>
</head>

<body>

<div class="fire"></div>

<h1>MAHANVI SADHU</h1>

<div class="subtitle">🔥 BORN TO RULE 🔥</div>

<script>
function createSpark() {
    const spark = document.createElement("div");
    spark.className = "spark";

    spark.style.left = Math.random() * 100 + "vw";
    spark.style.animationDuration =
        (2 + Math.random() * 3) + "s";

    spark.style.width = spark.style.height =
        (2 + Math.random() * 5) + "px";

    document.body.appendChild(spark);

    setTimeout(() => spark.remove(), 5000);
}

setInterval(createSpark, 80);
</script>

</body>
</html>
