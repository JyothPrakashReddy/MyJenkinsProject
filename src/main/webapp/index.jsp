<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <title>NexusMart — Premium E‑commerce | Amazon-Inspired Design</title>
    <!-- Google Fonts & Font Awesome 6 -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --amazon-bg: #EAEDED;
            --amazon-nav: #131921;
            --amazon-secondary: #232F3E;
            --amazon-orange: #FF9900;
            --amazon-orange-dark: #E68A00;
            --card-white: #FFFFFF;
            --text-dark: #0F1111;
            --text-muted: #565959;
            --border-light: #E3E6E6;
            --shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.06);
            --shadow-hover: 0 8px 20px rgba(0, 0, 0, 0.1);
            --success: #067D62;
            --fast-delivery: #C45500;
        }

        body {
            font-family: 'Inter', system-ui, -apple-system, 'Segoe UI', Roboto, sans-serif;
            background: var(--amazon-bg);
            color: var(--text-dark);
            line-height: 1.45;
        }

        /* amazon-like global */
        .container {
            max-width: 1500px;
            margin: 0 auto;
            padding: 0 24px;
        }

        /* header amazon style */
        .amazon-header {
            background: var(--amazon-nav);
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .header-row {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            padding: 8px 0;
        }

        .logo {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 26px;
            font-weight: 700;
            background: linear-gradient(135deg, #FFFFFF 30%, #FF9900 70%);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            letter-spacing: -0.5px;
            margin-right: 8px;
        }
        .logo span {
            color: #FF9900;
            background: none;
            -webkit-background-clip: unset;
            background-clip: unset;
        }
        .delivery-badge {
            display: flex;
            align-items: center;
            gap: 6px;
            color: #CCC;
            font-size: 13px;
            font-weight: 500;
            background: rgba(255,255,255,0.08);
            padding: 6px 12px;
            border-radius: 6px;
        }
        .delivery-badge i {
            color: var(--amazon-orange);
        }

        /* search bar amazon-like */
        .search-area {
            flex: 2;
            min-width: 240px;
            display: flex;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 1px 3px rgba(0,0,0,0.2);
        }
        .search-area input {
            flex: 1;
            padding: 12px 16px;
            border: none;
            font-size: 15px;
            outline: none;
            font-weight: 400;
        }
        .search-area button {
            background: var(--amazon-orange);
            border: none;
            padding: 0 18px;
            color: #0F1111;
            font-size: 18px;
            cursor: pointer;
            transition: background 0.2s;
        }
        .search-area button:hover {
            background: var(--amazon-orange-dark);
        }

        .header-actions {
            display: flex;
            align-items: center;
            gap: 18px;
        }
        .action-icon {
            color: white;
            background: transparent;
            display: flex;
            flex-direction: column;
            align-items: center;
            font-size: 13px;
            gap: 4px;
            cursor: pointer;
            transition: opacity 0.2s;
            text-decoration: none;
        }
        .action-icon i {
            font-size: 22px;
        }
        .cart-wrapper {
            position: relative;
        }
        .cart-count-badge {
            position: absolute;
            top: -10px;
            right: -12px;
            background: var(--amazon-orange);
            color: #0F1111;
            font-weight: bold;
            font-size: 12px;
            width: 20px;
            height: 20px;
            border-radius: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid white;
        }

        /* nav bottom bar */
        .nav-bottom {
            background: var(--amazon-secondary);
            color: white;
            padding: 8px 0;
            font-size: 14px;
            font-weight: 500;
        }
        .nav-links {
            display: flex;
            gap: 28px;
            flex-wrap: wrap;
            align-items: center;
        }
        .nav-links a {
            color: white;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 4px 0;
            transition: border 0.1s;
        }
        .nav-links a:hover {
            border-bottom: 2px solid var(--amazon-orange);
        }

        /* Hero banner Amazon style */
        .hero-modern {
            background: linear-gradient(97deg, #1a2a3a 0%, #0f2027 100%);
            margin: 16px 20px 24px 20px;
            border-radius: 24px;
            padding: 48px 48px;
            color: white;
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            background-image: url('https://images.unsplash.com/photo-1607082349566-187342175e2f?auto=format&fit=crop&w=1200&q=80');
            background-size: cover;
            background-position: center 35%;
            position: relative;
        }
        .hero-modern::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(0,0,0,0.7), rgba(0,0,0,0.4));
            border-radius: 24px;
        }
        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 600px;
        }
        .hero-content h1 {
            font-size: 3rem;
            font-weight: 700;
            letter-spacing: -0.02em;
            margin-bottom: 16px;
        }
        .hero-buttons {
            margin-top: 24px;
            display: flex;
            gap: 16px;
        }
        .btn-amazon {
            background: var(--amazon-orange);
            color: #0F1111;
            border: none;
            padding: 12px 28px;
            border-radius: 40px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s;
            font-size: 16px;
        }
        .btn-outline-light {
            background: transparent;
            border: 2px solid white;
            color: white;
            padding: 10px 26px;
            border-radius: 40px;
            font-weight: 600;
            cursor: pointer;
        }

        /* card grid / product layout */
        .section-title {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 8px;
            display: flex;
            align-items: baseline;
            justify-content: space-between;
        }
        .section-sub {
            color: var(--text-muted);
            margin-bottom: 24px;
            border-left: 4px solid var(--amazon-orange);
            padding-left: 12px;
        }

        .grid-categories {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
            gap: 20px;
            margin: 32px 0;
        }
        .category-card {
            background: var(--card-white);
            padding: 24px 12px;
            text-align: center;
            border-radius: 16px;
            transition: all 0.2s ease;
            cursor: pointer;
            border: 1px solid var(--border-light);
            box-shadow: var(--shadow-sm);
        }
        .category-card:hover {
            transform: translateY(-6px);
            box-shadow: var(--shadow-hover);
            border-color: var(--amazon-orange);
        }
        .category-icon {
            font-size: 42px;
            color: var(--amazon-orange);
            margin-bottom: 12px;
        }

        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
            gap: 26px;
            margin: 20px 0 40px;
        }
        .product-card {
            background: var(--card-white);
            border-radius: 18px;
            overflow: hidden;
            transition: transform 0.25s ease, box-shadow 0.25s;
            box-shadow: 0 4px 12px rgba(0,0,0,0.04);
            border: 1px solid var(--border-light);
            display: flex;
            flex-direction: column;
        }
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 30px -12px rgba(0,0,0,0.2);
        }
        .product-img {
            height: 220px;
            background: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }
        .product-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: scale 0.2s;
        }
        .product-card:hover .product-img img {
            scale: 1.02;
        }
        .product-info {
            padding: 16px;
            flex: 1;
        }
        .product-title {
            font-weight: 600;
            font-size: 16px;
            margin-bottom: 6px;
        }
        .price-block {
            display: flex;
            align-items: baseline;
            gap: 8px;
            margin: 8px 0;
        }
        .current-price {
            font-size: 22px;
            font-weight: 700;
            color: #B12704;
        }
        .old-price {
            font-size: 14px;
            text-decoration: line-through;
            color: var(--text-muted);
        }
        .rating-star {
            color: #FFA41C;
            letter-spacing: 1px;
            font-size: 14px;
        }
        .add-to-cart {
            background: var(--amazon-orange);
            border: none;
            width: 100%;
            padding: 12px;
            font-weight: 700;
            border-radius: 24px;
            margin-top: 12px;
            cursor: pointer;
            transition: background 0.2s;
            display: flex;
            gap: 10px;
            justify-content: center;
            align-items: center;
        }
        .add-to-cart:hover {
            background: var(--amazon-orange-dark);
        }

        /* Flash sale special */
        .flash-deal {
            background: linear-gradient(120deg, #FFFFFF 0%, #FEF3E2 100%);
            border-radius: 32px;
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            padding: 0;
            overflow: hidden;
            margin: 40px 0;
            box-shadow: 0 12px 35px rgba(0,0,0,0.08);
        }
        .deal-img {
            flex: 1.2;
            min-height: 320px;
            background: url('https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1000&q=80') center/cover;
        }
        .deal-content {
            flex: 1;
            padding: 32px 36px;
        }
        .timer-group {
            display: flex;
            gap: 18px;
            margin: 24px 0;
        }
        .time-card {
            background: #131921;
            color: white;
            border-radius: 14px;
            text-align: center;
            padding: 12px 14px;
            min-width: 70px;
            font-weight: 700;
            font-size: 22px;
        }

        /* testimonials */
        .testimonial-slider {
            display: flex;
            gap: 24px;
            overflow-x: auto;
            padding: 20px 4px;
            scrollbar-width: thin;
        }
        .testi-card {
            min-width: 320px;
            background: white;
            border-radius: 20px;
            padding: 24px;
            box-shadow: var(--shadow-sm);
        }
        .newsletter-modern {
            background: var(--amazon-secondary);
            border-radius: 32px;
            padding: 48px 32px;
            text-align: center;
            color: white;
            margin: 32px 0;
        }
        .newsletter-group {
            display: flex;
            justify-content: center;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 20px;
        }
        .newsletter-group input {
            padding: 14px 22px;
            border-radius: 60px;
            border: none;
            width: 320px;
            font-size: 16px;
        }
        footer {
            background: var(--amazon-nav);
            color: #ddd;
            padding: 40px 0 24px;
            margin-top: 30px;
        }
        @media (max-width: 768px) {
            .hero-content h1 { font-size: 2rem; }
            .header-row { flex-direction: column; align-items: stretch; }
            .search-area { width: 100%; }
            .deal-content { padding: 20px; }
        }
    </style>
</head>
<body>

<!-- Amazon-style Header -->
<div class="amazon-header">
    <div class="container header-row">
        <div class="logo">Nexus<span>Mart</span></div>
        <div class="delivery-badge"><i class="fas fa-map-marker-alt"></i> Deliver to <strong>India</strong></div>
        <div class="search-area">
            <input type="text" id="globalSearch" placeholder="Search NexusMart... electronics, fashion, deals" aria-label="Search">
            <button id="searchBtnHeader"><i class="fas fa-search"></i></button>
        </div>
        <div class="header-actions">
            <div class="action-icon"><i class="far fa-user"></i><span>Account</span></div>
            <div class="action-icon"><i class="far fa-heart"></i><span>Wishlist</span></div>
            <div class="cart-wrapper action-icon" id="cartIcon" style="cursor:pointer;">
                <i class="fas fa-shopping-cart"></i><span>Cart</span>
                <span class="cart-count-badge" id="cartCountDisplay">0</span>
            </div>
        </div>
    </div>
    <div class="nav-bottom">
        <div class="container nav-links">
            <a href="#"><i class="fas fa-bars"></i> All</a>
            <a href="#deals-section">Today's Deals</a>
            <a href="#">Customer Service</a>
            <a href="#">Registry</a>
            <a href="#">Sell</a>
            <a href="#">Electronics</a>
            <a href="#">Fashion</a>
        </div>
    </div>
</div>

<main>
    <!-- Hero Section Amazon vibe -->
    <div class="hero-modern">
        <div class="hero-content">
            <h1>Prakash Collection</h1>
            <p style="font-size: 1.2rem; opacity:0.9">Up to 70% off on summer essentials + free fast delivery</p>
            <div class="hero-buttons">
                <button class="btn-amazon" id="shopNowHero">Shop now <i class="fas fa-arrow-right"></i></button>
                <button class="btn-outline-light" id="dealsHeroBtn">Flash deals <i class="fas fa-bolt"></i></button>
            </div>
        </div>
    </div>

    <div class="container">
        <!-- Categories Section -->
        <div style="margin-top: 20px;">
            <div class="section-title">Shop by Category <i class="fas fa-chevron-right" style="color: var(--amazon-orange);"></i></div>
            <div class="section-sub">Explore curated collections just for you</div>
            <div class="grid-categories" id="categoriesContainer"></div>
        </div>

        <!-- Trending Products -->
        <div>
            <div class="section-title">Trending now <span style="font-size: 14px; font-weight: normal;">Based on views</span></div>
            <div class="products-grid" id="productGrid"></div>
        </div>

        <!-- Flash Sale + Deal timer -->
        <div id="deals-section"></div>
        <div class="flash-deal">
            <div class="deal-img"></div>
            <div class="deal-content">
                <h2 style="font-size: 28px;"><i class="fas fa-bolt" style="color:#FF9900;"></i> Limited-time Deal</h2>
                <p style="font-size: 18px; margin: 12px 0;">MacBook Air M2 – Next‑gen performance, now in flash sale</p>
                <div class="timer-group">
                    <div class="time-card"><span id="dealDays">00</span><div style="font-size:12px;">DAYS</div></div>
                    <div class="time-card"><span id="dealHours">00</span><div style="font-size:12px;">HRS</div></div>
                    <div class="time-card"><span id="dealMinutes">00</span><div style="font-size:12px;">MINS</div></div>
                    <div class="time-card"><span id="dealSeconds">00</span><div style="font-size:12px;">SEC</div></div>
                </div>
                <div class="price-block"><span class="current-price">$999</span> <span class="old-price">$1,299</span> <span style="background:#CC0C39; color:white; padding:4px 10px; border-radius: 20px;">Save 23%</span></div>
                <button class="btn-amazon" id="quickDealBtn" style="margin-top: 16px;"><i class="fas fa-cart-plus"></i> Add deal to cart</button>
            </div>
        </div>

        <!-- Customer testimonials -->
        <div class="section-title">What our customers say ⭐</div>
        <div class="testimonial-slider" id="testimonialsList">
            <div class="testi-card"><div class="rating-star">★★★★★</div><p>"Absolutely love the quality! Fast delivery too."</p><strong>- Riya S.</strong></div>
            <div class="testi-card"><div class="rating-star">★★★★☆</div><p>"Amazing selection of products, will buy again."</p><strong>- Ankit K.</strong></div>
            <div class="testi-card"><div class="rating-star">★★★★★</div><p>"Customer support resolved my issue in minutes."</p><strong>- Neha P.</strong></div>
        </div>

        <!-- Newsletter subscribe -->
        <div class="newsletter-modern">
            <h3><i class="far fa-envelope"></i> Get exclusive deals & coupons</h3>
            <p>Subscribe to our newsletter and unlock member-only flash sales.</p>
            <div class="newsletter-group">
                <input type="email" id="newsEmail" placeholder="Your email address">
                <button class="btn-amazon" id="subscribeNewsBtn">Subscribe →</button>
            </div>
            <div id="newsMsg" style="margin-top: 12px; font-size:14px;"></div>
        </div>
    </div>
</main>

<footer>
    <div class="container" style="display: flex; justify-content: space-between; flex-wrap: wrap; gap: 30px;">
        <div><strong>NexusMart</strong><br>© 2025, All Rights Reserved<br><i class="fab fa-amazon"></i> Inspired by Amazon</div>
        <div><strong>Get to Know Us</strong><br>About Us<br>Careers<br>Press Releases</div>
        <div><strong>Make Money with Us</strong><br>Sell products<br>Become affiliate</div>
        <div><strong>Let Us Help You</strong><br>Your Account<br>Returns Centre<br>Help</div>
    </div>
    <div style="text-align: center; margin-top: 35px; font-size:12px;">🔒 Secure checkout | Fast delivery guaranteed</div>
</footer>

<script>
    // ---------- AMAZON FRONTEND BEAUTIFIED DATA ----------
    const categoriesData = [
        { name: "Smartphones", icon: "fa-mobile-screen-button", color: "#FF9900" },
        { name: "Laptops", icon: "fa-laptop", color: "#FF9900" },
        { name: "Clothing", icon: "fa-shirt", color: "#FF9900" },
        { name: "Gadgets", icon: "fa-headphones", color: "#FF9900" },
        { name: "Footwear", icon: "fa-shoe-prints", color: "#FF9900" },
        { name: "Accessories", icon: "fa-gem", color: "#FF9900" }
    ];

    const productList = [
        { id: 101, title: "iPhone 15 Pro Max", price: 1199, oldPrice: 1299, rating: 5, reviews: 340, img: "https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&w=600&q=80", category: "Smartphones" },
        { id: 102, title: "Dell XPS 15", price: 1899, oldPrice: 2099, rating: 4, reviews: 189, img: "https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=600&q=80", category: "Laptops" },
        { id: 103, title: "Noise Cancelling Headphones", price: 299, oldPrice: 449, rating: 5, reviews: 783, img: "https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?auto=format&fit=crop&w=600&q=80", category: "Gadgets" },
        { id: 104, title: "Men's Casual Blazer", price: 89, oldPrice: 149, rating: 4, reviews: 210, img: "https://images.unsplash.com/photo-1594938298603-c8148c4dae35?auto=format&fit=crop&w=600&q=80", category: "Clothing" },
        { id: 105, title: "Running Shoes Ultraboost", price: 139, oldPrice: 180, rating: 5, reviews: 450, img: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=600&q=80", category: "Footwear" },
        { id: 106, title: "Smart Watch Series X", price: 249, oldPrice: 399, rating: 4, reviews: 620, img: "https://images.unsplash.com/photo-1579586337278-3befd40fd17a?auto=format&fit=crop&w=600&q=80", category: "Accessories" },
        { id: 107, title: "iPad Air 5th Gen", price: 649, oldPrice: 749, rating: 5, reviews: 305, img: "https://images.unsplash.com/photo-1585792180666-f7347c490ee2?auto=format&fit=crop&w=600&q=80", category: "Gadgets" },
        { id: 108, title: "Leather Backpack", price: 79, oldPrice: 120, rating: 4, reviews: 128, img: "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=600&q=80", category: "Accessories" }
    ];

    let cartItemsCount = 0;

    function updateCartUI() {
        document.getElementById('cartCountDisplay').innerText = cartItemsCount;
        localStorage.setItem('cartCount', cartItemsCount);
    }

    function addToCart(productId) {
        const product = productList.find(p => p.id === productId);
        if (product) {
            cartItemsCount++;
            updateCartUI();
            const btn = document.querySelector(`.add-btn-${productId}`);
            if (btn) {
                const originalHtml = btn.innerHTML;
                btn.innerHTML = '<i class="fas fa-check"></i> Added!';
                btn.style.background = "#067D62";
                setTimeout(() => {
                    btn.innerHTML = originalHtml;
                    btn.style.background = "#FF9900";
                }, 1000);
            }
            // mini feedback
            const toastMsg = document.createElement('div');
            toastMsg.innerText = `✨ ${product.title} added to cart`;
            toastMsg.style.position = 'fixed'; toastMsg.style.bottom = '20px'; toastMsg.style.right = '20px';
            toastMsg.style.background = '#131921'; toastMsg.style.color = 'white'; toastMsg.style.padding = '12px 20px';
            toastMsg.style.borderRadius = '40px'; toastMsg.style.zIndex = '9999'; toastMsg.style.fontWeight = '500';
            document.body.appendChild(toastMsg);
            setTimeout(() => toastMsg.remove(), 1800);
        }
    }

    function renderCategories() {
        const container = document.getElementById('categoriesContainer');
        container.innerHTML = categoriesData.map(cat => `
            <div class="category-card" data-cat="${cat.name}">
                <div class="category-icon"><i class="fas ${cat.icon}"></i></div>
                <h4>${cat.name}</h4>
                <p style="font-size:12px; color:#007185">Shop now →</p>
            </div>
        `).join('');
        document.querySelectorAll('.category-card').forEach(card => {
            card.addEventListener('click', (e) => {
                const catName = card.getAttribute('data-cat');
                document.getElementById('globalSearch').value = catName;
                filterProductsBySearch(catName);
            });
        });
    }

    function renderProducts(productsArray) {
        const grid = document.getElementById('productGrid');
        grid.innerHTML = productsArray.map(p => `
            <div class="product-card">
                <div class="product-img"><img src="${p.img}" alt="${p.title}" loading="lazy"></div>
                <div class="product-info">
                    <div class="product-title">${p.title}</div>
                    <div class="rating-star">${'★'.repeat(p.rating)}${'☆'.repeat(5-p.rating)} <span style="color:#565959">(${p.reviews})</span></div>
                    <div class="price-block"><span class="current-price">$${p.price}</span> ${p.oldPrice ? `<span class="old-price">$${p.oldPrice}</span>` : ''}</div>
                    <button class="add-to-cart add-btn-${p.id}" data-id="${p.id}"><i class="fas fa-shopping-cart"></i> Add to cart</button>
                </div>
            </div>
        `).join('');
        productList.forEach(p => {
            const btn = document.querySelector(`.add-btn-${p.id}`);
            if (btn) btn.addEventListener('click', () => addToCart(p.id));
        });
    }

    function filterProductsBySearch(query) {
        const searchTerm = query.trim().toLowerCase();
        if (!searchTerm) return renderProducts(productList);
        const filtered = productList.filter(p => p.title.toLowerCase().includes(searchTerm) || p.category.toLowerCase().includes(searchTerm));
        renderProducts(filtered);
        document.getElementById('productGrid').scrollIntoView({ behavior: 'smooth', block: 'start' });
    }

    // countdown timer (24h)
    function initDealTimer() {
        let target = new Date();
        target.setDate(target.getDate() + 1);
        target.setHours(10, 0, 0, 0);
        if (target < new Date()) target.setDate(target.getDate() + 1);
        function updateTimer() {
            const now = new Date();
            const diff = target - now;
            if (diff <= 0) {
                document.getElementById('dealDays').innerText = '00'; document.getElementById('dealHours').innerText = '00';
                document.getElementById('dealMinutes').innerText = '00'; document.getElementById('dealSeconds').innerText = '00';
                return;
            }
            const days = Math.floor(diff / (1000*60*60*24));
            const hours = Math.floor((diff % (86400000)) / 3600000);
            const mins = Math.floor((diff % 3600000) / 60000);
            const secs = Math.floor((diff % 60000) / 1000);
            document.getElementById('dealDays').innerText = days;
            document.getElementById('dealHours').innerText = String(hours).padStart(2,'0');
            document.getElementById('dealMinutes').innerText = String(mins).padStart(2,'0');
            document.getElementById('dealSeconds').innerText = String(secs).padStart(2,'0');
        }
        updateTimer();
        setInterval(updateTimer, 1000);
    }

    // event listeners
    document.getElementById('searchBtnHeader').addEventListener('click', () => {
        const val = document.getElementById('globalSearch').value;
        filterProductsBySearch(val);
    });
    document.getElementById('globalSearch').addEventListener('keypress', (e) => {
        if(e.key === 'Enter') filterProductsBySearch(e.target.value);
    });
    document.getElementById('shopNowHero').addEventListener('click', () => {
        document.getElementById('productGrid').scrollIntoView({ behavior: 'smooth' });
    });
    document.getElementById('dealsHeroBtn').addEventListener('click', () => {
        document.getElementById('deals-section').scrollIntoView({ behavior: 'smooth' });
    });
    document.getElementById('quickDealBtn').addEventListener('click', () => {
        const macProduct = productList.find(p => p.title.includes("MacBook") || p.title.includes("Dell XPS"));
        if (macProduct) addToCart(macProduct.id);
        else { cartItemsCount++; updateCartUI(); alert("Deal item added!"); }
    });
    document.getElementById('subscribeNewsBtn').addEventListener('click', () => {
        const email = document.getElementById('newsEmail').value;
        const msgDiv = document.getElementById('newsMsg');
        if(!email || !email.includes('@')) {
            msgDiv.innerHTML = '<i class="fas fa-exclamation-circle"></i> Valid email required';
            msgDiv.style.color = '#FFB347';
        } else {
            msgDiv.innerHTML = '✅ Subscribed! Enjoy exclusive perks.';
            msgDiv.style.color = '#A5D6A5';
            document.getElementById('newsEmail').value = '';
            setTimeout(() => msgDiv.innerHTML = '', 2500);
        }
    });

    // initialize
    renderCategories();
    renderProducts(productList);
    const savedCount = localStorage.getItem('cartCount');
    if(savedCount) cartItemsCount = parseInt(savedCount) || 0;
    updateCartUI();
    initDealTimer();
    document.getElementById('cartIcon').addEventListener('click', () => {
        alert(`🛒 You have ${cartItemsCount} item(s) in cart. (Checkout demo)`);
    });
</script>
</body>
</html>
