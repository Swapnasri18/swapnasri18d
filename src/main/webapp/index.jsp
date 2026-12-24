
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MAHANVIIT ✨</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    overflow: hidden;
    background: radial-gradient(circle at center,
        #31105c, #100522, #02010a);
    font-family: Georgia, serif;
}

/* Magical background */
.stars {
    position: absolute;
    width: 100%;
    height: 100%;
    background-image:
      radial-gradient(white 1px, transparent 1px),
      radial-gradient(#ffb6ff 1px, transparent 1px);
    background-size: 65px 65px, 100px 100px;
    animation: stars 15s linear infinite;
}

@keyframes stars {
    from { transform: translateY(0); }
    to { transform: translateY(-100px); }
}

/* Glowing background circles */
.glow {
    position: absolute;
    width: 300px;
    height: 300px;
    background: #bd36ff;
    filter: blur(150px);
    opacity: 0.5;
    animation: pulse 3s infinite alternate;
}

@keyframes pulse {
    from { transform: scale(0.8); }
    to { transform: scale(1.5); }
}

/* Main name */
h1 {
    position: relative;
    font-size: clamp(40px, 10vw, 100px);
    font-weight: bold;
    letter-spacing: 8px;
    text-align: center;
    color: transparent;
    background: linear-gradient(
        90deg,
        #fff7ad,
        #ff8cf4,
        #ffffff,
        #ffd700,
        #ff8cf4
    );
    background-size: 300%;
    background-clip: text;
    -webkit-background-clip: text;
    animation: shine 3s linear infinite,
               floating 3s ease-in-out infinite;
    filter: drop-shadow(0 0 15px #ff69f5)
            drop-shadow(0 0 35px #a020f0);
}

@keyframes shine {
    from { background-position: 0%; }
    to { background-position: 300%; }
}

@keyframes floating {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-15px); }
}

/* Sparkles */
.sparkle {
    position: absolute;
    color: white;
    font-size: 22px;
    animation: sparkle 2s infinite ease-in-out;
}

@keyframes sparkle {
    0%, 100% {
        opacity: 0;
        transform: scale(0.3) rotate(0deg);
    }
    50% {
        opacity: 1;
        transform: scale(1.5) rotate(180deg);
        text-shadow: 0 0 20px white;
    }
}

.subtitle {
    position: absolute;
    top: 60%;
    color: #f8caff;
    letter-spacing: 5px;
    font-size: 14px;
    text-shadow: 0 0 15px #ff69f5;
}
</style>
</head>

<body>

<div class="stars"></div>
<div class="glow"></div>

<h1>MAHANVIIT</h1>

<div class="subtitle">✦ A NAME THAT SHINES ✦</div>

<script>
function createSparkle() {
    const star = document.createElement("div");
    star.className = "sparkle";
    star.innerHTML = "✦";

    star.style.left = Math.random() * 100 + "vw";
    star.style.top = Math.random() * 100 + "vh";
    star.style.animationDuration =
        (1 + Math.random() * 2) + "s";

    document.body.appendChild(star);

    setTimeout(() => star.remove(), 3000);
}

setInterval(createSparkle, 180);
</script>

</body>
</html>
