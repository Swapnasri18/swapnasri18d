
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>MAHANVI SADHU - Indian Spices</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #fffaf0;
    color: #382719;
}

header {
    background: #542b16;
    color: white;
    padding: 20px 5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.logo {
    font-size: 27px;
    font-weight: bold;
    color: #ffd36b;
}

nav a {
    color: white;
    text-decoration: none;
    margin: 10px;
    font-weight: bold;
}

.cart-btn {
    background: #e6a23c;
    border: none;
    padding: 12px 20px;
    border-radius: 20px;
    cursor: pointer;
}

.hero {
    background:
    linear-gradient(#0008,#0008),
    url("https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=1400");

    background-size: cover;
    background-position: center;
    text-align: center;
    padding: 110px 20px;
    color: white;
}

.hero h1 {
    font-size: 55px;
    color: #ffd36b;
    margin-bottom: 20px;
}

.hero p {
    font-size: 22px;
    margin: 20px;
}

.hero button {
    background: #e6a23c;
    padding: 15px 35px;
    border: none;
    border-radius: 30px;
    font-size: 18px;
    cursor: pointer;
}

.section {
    padding: 55px 5%;
}

.section h2 {
    text-align: center;
    font-size: 34px;
    color: #8b421c;
    margin-bottom: 35px;
}

.products {
    display: grid;
    grid-template-columns:
    repeat(auto-fit, minmax(230px, 1fr));
    gap: 25px;
}

.product {
    background: white;
    padding: 15px;
    text-align: center;
    border-radius: 18px;
    box-shadow: 0 4px 15px #0002;
}

.product img {
    width: 100%;
    height: 210px;
    object-fit: cover;
    border-radius: 12px;
}

.product h3 {
    margin: 15px 0;
}

.price {
    color: #b64b16;
    font-size: 22px;
    font-weight: bold;
    margin: 15px;
}

.product button {
    background: #7b3519;
    color: white;
    padding: 12px 25px;
    border: none;
    border-radius: 25px;
    cursor: pointer;
}

.product button:hover {
    background: #c16b27;
}

.about {
    background: #f3e3c6;
    text-align: center;
    padding: 50px 10%;
    line-height: 1.8;
}

#cartItems {
    background: white;
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0 3px 12px #0002;
}

footer {
    background: #542b16;
    color: white;
    text-align: center;
    padding: 30px;
    line-height: 2;
}

@media(max-width:600px) {
    .hero h1 {
        font-size: 35px;
    }

    header {
        justify-content: center;
    }
}
</style>
</head>

<body>

<header>

    <div class="logo">MAHANVI SADHU</div>

    <nav>
        <a href="#home">Home</a>
        <a href="#products">Spices</a>
        <a href="#about">About</a>
        <a href="#contact">Contact</a>
    </nav>

    <button class="cart-btn" onclick="showCart()">
        Shopping Cart (<span id="count">0</span>)
    </button>

</header>

<section class="hero" id="home">

    <h1>MAHANVI SADHU</h1>

    <p>Authentic Indian Spices for Every Kitchen</p>

    <p>Fresh Aroma | Rich Taste | Natural Flavours</p>

    <button onclick="document.getElementById('products').scrollIntoView()">
        Shop Spices Now
    </button>

</section>

<section class="section" id="products">

    <h2>Our Premium Spices</h2>

    <div class="products" id="productList"></div>

</section>

<section class="section" id="cart">

    <h2>Your Shopping Cart</h2>

    <div id="cartItems">
        Your cart is empty.
    </div>

</section>

<section class="about" id="about">

    <h2>About MAHANVI SADHU</h2>

    <p>
        Welcome to MAHANVI SADHU!

        Discover authentic Indian spices and traditional flavours.
        Bring freshness, aroma and delicious taste to every meal.
        Experience the richness of Indian cooking with us.
    </p>

</section>

<section class="section" id="contact">

    <h2>Contact Us</h2>

    <p style="text-align:center;line-height:2">
        MAHANVI SADHU Spices Store<br>
        Email: mahanvi@example.com<br>
        Phone: +91 XXXXXXXXXX
    </p>

</section>

<footer>

    <h2>MAHANVI SADHU</h2>

    <p>Bringing Indian Flavours to Your Home</p>

    <p>Copyright &copy; 2026 MAHANVI SADHU</p>

</footer>

<script>

const products = [

{
name: "Red Chilli Powder",
price: 150,
weight: "250g",
image: "https://images.unsplash.com/photo-1588252303782-cb80119abd6d?w=500"
},

{
name: "Turmeric Powder",
price: 120,
weight: "250g",
image: "https://images.unsplash.com/photo-1615485500704-8e990f9900f2?w=500"
},

{
name: "Coriander Seeds",
price: 100,
weight: "250g",
image: "https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=500"
},

{
name: "Black Pepper",
price: 180,
weight: "100g",
image: "https://images.unsplash.com/photo-1506368249639-73a05d6f6488?w=500"
},

{
name: "Green Cardamom",
price: 250,
weight: "50g",
image: "https://images.unsplash.com/photo-1506368249639-73a05d6f6488?w=500"
},

{
name: "Cumin Seeds",
price: 110,
weight: "250g",
image: "https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=500"
},

{
name: "Cinnamon Sticks",
price: 130,
weight: "100g",
image: "https://images.unsplash.com/photo-1506368249639-73a05d6f6488?w=500"
},

{
name: "Cloves",
price: 160,
weight: "100g",
image: "https://images.unsplash.com/photo-1615485500834-bc10199bc727?w=500"
},

{
name: "Mustard Seeds",
price: 90,
weight: "250g",
image: "https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=500"
},

{
name: "Garam Masala",
price: 140,
weight: "100g",
image: "https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=500"
}

];

let cart = [];

const formatINR = amount =>
    new Intl.NumberFormat("en-IN", {
        style: "currency",
        currency: "INR",
        minimumFractionDigits: 2
    }).format(amount);

const productList = document.getElementById("productList");

products.forEach((product, index) => {

    productList.innerHTML += `

    <div class="product">

        <img
            src="${product.image}"
            alt="${product.name}"
            onerror="this.src='https://placehold.co/400x250/f4e2c4/542b16?text=Indian+Spices'"
        >

        <h3>${product.name}</h3>

        <p>Pack Size: ${product.weight}</p>

        <div class="price">
            ${formatINR(product.price)}
        </div>

        <button onclick="addToCart(${index})">
            Add to Cart
        </button>

    </div>

    `;

});

function addToCart(index) {

    cart.push(products[index]);

    document.getElementById("count").innerText = cart.length;

    renderCart();

}

function renderCart() {

    const cartItems = document.getElementById("cartItems");

    if (cart.length === 0) {

        cartItems.innerHTML = "Your cart is empty.";

        return;

    }

    let total = 0;
    let html = "";

    cart.forEach((item, index) => {

        total += item.price;

        html += `

        <p style="margin:15px 0">

            ${item.name} (${item.weight})

            - ${formatINR(item.price)}

            <button onclick="removeItem(${index})">
                Remove
            </button>

        </p>

        `;

    });

    html += `

    <hr>

    <h3 style="margin-top:20px">

        Total Amount: ${formatINR(total)}

    </h3>

    `;

    cartItems.innerHTML = html;

}

function removeItem(index) {

    cart.splice(index, 1);

    document.getElementById("count").innerText = cart.length;

    renderCart();

}

function showCart() {

    document.getElementById("cart").scrollIntoView({
        behavior: "smooth"
    });

}

</script>

</body>
</html>
