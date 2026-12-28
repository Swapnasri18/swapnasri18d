
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MAHANVI | Kids Shopping</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
}

body {
    background: #fff9f2;
    color: #333;
}

header {
    background: #ff70a6;
    color: white;
    padding: 20px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.logo {
    font-size: 30px;
    font-weight: bold;
}

nav a {
    color: white;
    text-decoration: none;
    margin: 0 12px;
    font-weight: bold;
}

.cart {
    background: white;
    color: #ff4081;
    padding: 10px 18px;
    border-radius: 25px;
    cursor: pointer;
    border: none;
    font-weight: bold;
}

.hero {
    padding: 65px 20px;
    text-align: center;
    background: linear-gradient(120deg, #ffe0ec, #d9f4ff);
}

.hero h1 {
    font-size: 48px;
    color: #ff4081;
}

.hero p {
    font-size: 19px;
    margin: 15px;
}

.hero button {
    background: #ff70a6;
    color: white;
    border: none;
    padding: 14px 30px;
    border-radius: 30px;
    font-size: 17px;
    cursor: pointer;
}

.section {
    padding: 45px 7%;
}

.section h2 {
    text-align: center;
    color: #ff4081;
    font-size: 30px;
    margin-bottom: 30px;
}

.categories, .products {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
    gap: 22px;
}

.category {
    background: #fff;
    padding: 25px;
    border-radius: 18px;
    text-align: center;
    box-shadow: 0 3px 12px #ddd;
    font-size: 20px;
}

.category span {
    display: block;
    font-size: 45px;
    margin-bottom: 10px;
}

.product {
    background: white;
    border-radius: 18px;
    padding: 15px;
    text-align: center;
    box-shadow: 0 3px 12px #ddd;
}

.product img {
    width: 100%;
    height: 190px;
    object-fit: cover;
    border-radius: 12px;
}

.product h3 {
    margin: 12px 0;
}

.price {
    color: #ff4081;
    font-weight: bold;
    font-size: 20px;
    margin: 10px;
}

.product button {
    background: #ff70a6;
    color: white;
    border: none;
    padding: 11px 22px;
    border-radius: 25px;
    cursor: pointer;
}

.product button:hover, .hero button:hover {
    background: #ff4081;
}

#cartItems {
    background: white;
    padding: 20px;
    border-radius: 15px;
    margin-top: 20px;
}

footer {
    text-align: center;
    background: #ff70a6;
    color: white;
    padding: 25px;
    margin-top: 30px;
}

@media(max-width:600px) {
    header {
        justify-content: center;
        text-align: center;
    }
    .hero h1 {
        font-size: 34px;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">🎀 MAHANVI</div>

    <nav>
        <a href="#home">Home</a>
        <a href="#categories">Categories</a>
        <a href="#products">Products</a>
        <a href="#contact">Contact</a>
    </nav>

    <button class="cart" onclick="showCart()">
        🛒 Cart (<span id="count">0</span>)
    </button>
</header>

<section class="hero" id="home">
    <h1>Welcome to MAHANVI! 🌈</h1>
    <p>Little Fashion, Big Happiness! 🧸</p>
    <p>Discover Cute Clothes, Toys & Accessories for Kids.</p>
    <button onclick="document.getElementById('products').scrollIntoView()">
        Shop Now ❤️
    </button>
</section>

<section class="section" id="categories">
    <h2>🌟 Shop By Category</h2>

    <div class="categories">
        <div class="category"><span>👗</span>Girls Wear</div>
        <div class="category"><span>👕</span>Boys Wear</div>
        <div class="category"><span>👶</span>Baby Wear</div>
        <div class="category"><span>🧸</span>Toys</div>
        <div class="category"><span>👟</span>Shoes</div>
    </div>
</section>

<section class="section" id="products">
    <h2>💖 Our Best Products</h2>

    <div class="products" id="productList"></div>
</section>

<section class="section" id="cartSection">
    <h2>🛒 Your Shopping Cart</h2>
    <div id="cartItems">
        Your cart is empty!
    </div>
</section>

<section class="section" id="contact">
    <h2>📞 Contact MAHANVI</h2>
    <p style="text-align:center">
        Email: mahanvi@example.com<br><br>
        Thank you for shopping with us! 💕
    </p>
</section>

<footer>
    <h2>🎀 MAHANVI Kids Shopping</h2>
    <p>Made with ❤️ for Little Stars</p>
    <p>© 2026 MAHANVI. All Rights Reserved.</p>
</footer>

<script>
const products = [
    {
        name: "Cute Pink Frock",
        price: 599,
        image: "https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=500"
    },
    {
        name: "Kids Fashion Dress",
        price: 799,
        image: "https://images.unsplash.com/photo-1503919005314-30d93d07d823?w=500"
    },
    {
        name: "Baby Outfit",
        price: 499,
        image: "https://images.unsplash.com/photo-1519689680058-324335c77eba?w=500"
    },
    {
        name: "Cute Teddy Bear",
        price: 399,
        image: "https://images.unsplash.com/photo-1559454403-b8fb88521f11?w=500"
    },
    {
        name: "Kids Shoes",
        price: 699,
        image: "https://images.unsplash.com/photo-1514989940723-e8e51635b782?w=500"
    },
    {
        name: "Kids Casual Wear",
        price: 549,
        image: "https://images.unsplash.com/photo-1471286174890-9c112ffca5b4?w=500"
    }
];

let cart = [];

const productList = document.getElementById("productList");

products.forEach((product, index) => {
    productList.innerHTML += `
        <div class="product">
            <img src="${product.image}" alt="${product.name}">
            <h3>${product.name}</h3>
            <div class="price">₹${product.price}</div>
            <button onclick="addToCart(${index})">
                Add to Cart 🛒
            </button>
        </div>
    `;
});

function addToCart(index) {
    cart.push(products[index]);
    document.getElementById("count").innerText = cart.length;
    renderCart();
    alert("Product added to cart! 💖");
}

function renderCart() {
    const cartItems = document.getElementById("cartItems");

    if (cart.length === 0) {
        cartItems.innerHTML = "Your cart is empty!";
        return;
    }

    let total = 0;
    let html = "";

    cart.forEach((item, index) => {
        total += item.price;
        html += `
            <p style="margin:12px 0">
                ${item.name} - ₹${item.price}
                <button onclick="removeItem(${index})">
                    ❌ Remove
                </button>
            </p>
        `;
    });

    html += `
        <hr>
        <h3 style="margin-top:15px">
            Total Amount: ₹${total}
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
    document.getElementById("cartSection").scrollIntoView({
        behavior: "smooth"
    });
}
</script>

</body>
</html>
