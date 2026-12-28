<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MAHANVI SADHU</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #fff8ed;
    text-align: center;
}

header {
    background: #512b17;
    color: #ffd36b;
    padding: 22px;
    font-size: 28px;
    font-weight: bold;
}

.hero {
    padding: 100px 20px;
    background: linear-gradient(#0007,#0007),
    url("https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=1200");
    background-size: cover;
    background-position: center;
    color: white;
}

.hero h1 {
    font-size: 45px;
    color: #ffd36b;
}

.hero p {
    font-size: 20px;
    margin: 20px;
}

button {
    background: #d98b25;
    color: white;
    padding: 13px 28px;
    border: none;
    border-radius: 25px;
    font-size: 16px;
    cursor: pointer;
}

.products {
    padding: 45px 20px;
}

.products h2 {
    color: #783b1b;
    margin-bottom: 25px;
}

.items {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 20px;
}

.card {
    background: white;
    width: 220px;
    padding: 15px;
    border-radius: 15px;
    box-shadow: 0 3px 12px #0002;
}

.card img {
    width: 100%;
    height: 140px;
    object-fit: cover;
    border-radius: 10px;
}

.card h3 {
    margin: 12px;
    color: #783b1b;
}

footer {
    background: #512b17;
    color: white;
    padding: 20px;
}

@media(max-width:600px) {
    .hero h1 { font-size: 32px; }
}
</style>
</head>

<body>

<header>
    MAHANVI SADHU
</header>

<section class="hero">
    <h1>Welcome to MAHANVI SADHU</h1>
    <p>Authentic Indian Spices | Pure Taste | Fresh Aroma</p>
    <button onclick="document.getElementById('products').scrollIntoView()">
        Explore Spices
    </button>
</section>

<section class="products" id="products">
    <h2>Our Special Spices</h2>

    <div class="items">

        <div class="card">
            <img src="https://images.unsplash.com/photo-1615485500704-8e990f9900f2?w=400" alt="Turmeric">
            <h3>Turmeric Powder</h3>
            <p>₹120 / 250g</p>
        </div>

        <div class="card">
            <img src="https://images.unsplash.com/photo-1588252303782-cb80119abd6d?w=400" alt="Chilli">
            <h3>Red Chilli Powder</h3>
            <p>₹150 / 250g</p>
        </div>

        <div class="card">
            <img src="https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=400" alt="Spices">
            <h3>Indian Masala</h3>
            <p>₹180 / 250g</p>
        </div>

    </div>
</section>

<footer>
    <h3>MAHANVI SADHU</h3>
    <p>Bringing Traditional Indian Flavours to Your Kitchen</p>
    <p>Copyright &copy; 2026 MAHANVI SADHU</p>
</footer>

</body>
</html>
