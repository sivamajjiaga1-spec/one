<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Bengaluru Luxe · premium e‑commerce</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" integrity="sha512-DTOQO9RWCH3ppGqcWaEA1BIZOC6xxalwEsw9c2QQeAIftl+Vegovlnee1c9QX4TctnWMn13TZye+giMm8e2LwA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700;14..32,800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --bg: #faf9f6;
            --surface: #ffffff;
            --ink: #1b1e24;
            --ink-soft: #4a4f5a;
            --muted: #8e8e93;
            --gold: #b8860b;
            --gold-light: #d4a843;
            --gold-soft: #e7d4a8;
            --gold-bg: #faf6ec;
            --accent: #1a2a3a;
            --success: #2ecc71;
            --shadow-sm: 0 12px 30px -8px rgba(0, 0, 0, 0.04);
            --shadow-hover: 0 28px 48px -12px rgba(184, 134, 11, 0.16);
            --radius: 24px;
            --transition: 0.3s cubic-bezier(0.2, 0, 0, 1);
            --container: 1360px;
        }

        body {
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            background: var(--bg);
            color: var(--ink);
            line-height: 1.5;
            -webkit-font-smoothing: antialiased;
            padding: 24px;
        }

        .store-wrapper {
            max-width: var(--container);
            margin: 0 auto;
            background: var(--surface);
            border-radius: 44px;
            box-shadow: 0 40px 90px -20px rgba(0, 0, 0, 0.08);
            padding: 36px 44px 48px;
            transition: var(--transition);
            border: 1px solid rgba(184, 134, 11, 0.12);
            position: relative;
            overflow: hidden;
        }

        /* subtle Bangalore-inspired pattern */
        .store-wrapper::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #b8860b, #d4a843, #b8860b, #d4a843);
            border-radius: 44px 44px 0 0;
        }

        /* ===== HEADER ===== */
        .store-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            border-bottom: 2px solid #f0ece4;
            padding-bottom: 24px;
            margin-bottom: 36px;
            gap: 16px;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .brand-icon {
            font-size: 2.8rem;
            color: var(--gold);
            background: var(--gold-bg);
            padding: 12px;
            border-radius: 26px;
            box-shadow: 0 8px 24px rgba(184, 134, 11, 0.12);
            line-height: 1;
            position: relative;
        }

        .brand-icon::after {
            content: 'BNG';
            position: absolute;
            bottom: -4px;
            right: -4px;
            font-size: 0.5rem;
            font-weight: 800;
            color: var(--gold);
            background: white;
            padding: 2px 6px;
            border-radius: 20px;
            letter-spacing: 0.5px;
            border: 1px solid var(--gold-soft);
        }

        .brand h1 {
            font-family: 'Playfair Display', serif;
            font-size: 2.4rem;
            font-weight: 800;
            letter-spacing: -0.02em;
            background: linear-gradient(145deg, #1a2a3a, #0d1624);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .brand h1 span {
            background: linear-gradient(135deg, #b8860b, #d4a843);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .brand-tagline {
            font-size: 0.7rem;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: var(--muted);
            font-weight: 600;
            margin-top: 2px;
        }

        .header-actions {
            display: flex;
            gap: 16px;
            align-items: center;
            flex-wrap: wrap;
        }

        .search-box {
            display: flex;
            align-items: center;
            background: var(--gold-bg);
            border-radius: 60px;
            padding: 6px 6px 6px 20px;
            border: 1px solid transparent;
            transition: var(--transition);
            min-width: 240px;
        }

        .search-box:focus-within {
            border-color: var(--gold);
            background: white;
            box-shadow: 0 0 0 4px rgba(184, 134, 11, 0.12);
        }

        .search-box input {
            border: 0;
            background: transparent;
            outline: none;
            width: 100%;
            font-size: 0.95rem;
            padding: 8px 0;
            color: var(--ink);
        }

        .search-box input::placeholder {
            color: var(--muted);
        }

        .search-box button {
            background: var(--gold);
            border: 0;
            color: white;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            cursor: pointer;
            display: grid;
            place-items: center;
            transition: var(--transition);
        }

        .search-box button:hover {
            background: #9a6f09;
            transform: scale(1.05);
        }

        .cart-icon {
            position: relative;
            font-size: 1.5rem;
            color: var(--ink);
            background: var(--gold-bg);
            padding: 12px 20px;
            border-radius: 60px;
            transition: var(--transition);
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 10px;
            border: 1px solid transparent;
        }

        .cart-icon:hover {
            border-color: var(--gold);
            background: white;
        }

        .cart-badge {
            background: var(--gold);
            color: white;
            font-size: 0.75rem;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 30px;
            letter-spacing: 0.3px;
        }

        .profile {
            display: flex;
            align-items: center;
            gap: 10px;
            background: var(--gold-bg);
            padding: 8px 20px 8px 14px;
            border-radius: 60px;
            font-weight: 500;
            color: var(--ink);
            border: 1px solid transparent;
            transition: var(--transition);
            cursor: pointer;
        }

        .profile:hover {
            border-color: var(--gold);
            background: white;
        }

        .profile i {
            font-size: 1.6rem;
            color: var(--gold);
        }

        /* ===== HERO / BANNER ===== */
        .hero-banner {
            background: linear-gradient(135deg, #1a2a3a 0%, #0f1a26 100%);
            border-radius: 32px;
            padding: 52px 48px;
            margin-bottom: 40px;
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 24px;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .hero-banner::after {
            content: '✦';
            position: absolute;
            right: -20px;
            bottom: -80px;
            font-size: 20rem;
            color: rgba(184, 134, 11, 0.06);
            pointer-events: none;
        }

        .hero-banner::before {
            content: 'BENGALURU';
            position: absolute;
            top: 20px;
            left: 48px;
            font-size: 0.7rem;
            letter-spacing: 6px;
            color: rgba(184, 134, 11, 0.3);
            font-weight: 700;
        }

        .hero-content h2 {
            font-family: 'Playfair Display', serif;
            font-size: 3rem;
            font-weight: 800;
            letter-spacing: -0.02em;
            margin-bottom: 10px;
            line-height: 1.15;
        }

        .hero-content h2 span {
            color: var(--gold-light);
        }

        .hero-content p {
            opacity: 0.8;
            max-width: 480px;
            margin-bottom: 28px;
            font-size: 1.05rem;
        }

        .hero-actions {
            display: flex;
            gap: 14px;
            flex-wrap: wrap;
        }

        .btn-gold {
            background: linear-gradient(135deg, #b8860b, #d4a843);
            color: #1a1a1a;
            border: none;
            padding: 14px 32px;
            border-radius: 60px;
            font-weight: 700;
            font-size: 0.95rem;
            cursor: pointer;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 12px 24px -8px rgba(184, 134, 11, 0.3);
        }

        .btn-gold:hover {
            transform: translateY(-2px);
            box-shadow: 0 18px 32px -8px rgba(184, 134, 11, 0.4);
        }

        .btn-outline {
            background: transparent;
            border: 2px solid rgba(255, 255, 255, 0.2);
            color: white;
            padding: 14px 32px;
            border-radius: 60px;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        .btn-outline:hover {
            border-color: var(--gold-light);
            background: rgba(184, 134, 11, 0.08);
        }

        /* ===== FEATURE CARDS ===== */
        .feature-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 20px;
            margin-bottom: 48px;
        }

        .feature-card {
            background: var(--gold-bg);
            padding: 20px 18px;
            border-radius: 28px;
            display: flex;
            align-items: center;
            gap: 16px;
            transition: var(--transition);
            border: 1px solid rgba(184, 134, 11, 0.08);
            cursor: default;
        }

        .feature-card:hover {
            background: white;
            border-color: var(--gold);
            transform: translateY(-4px);
            box-shadow: 0 16px 32px -12px rgba(184, 134, 11, 0.14);
        }

        .feature-card i {
            font-size: 2.2rem;
            color: var(--gold);
            width: 48px;
            text-align: center;
            transition: var(--transition);
        }

        .feature-card:hover i {
            transform: scale(1.1);
        }

        .feature-card h4 {
            font-size: 1rem;
            font-weight: 700;
            color: var(--ink);
            letter-spacing: -0.01em;
        }

        .feature-card p {
            font-size: 0.8rem;
            color: var(--ink-soft);
            margin-top: 2px;
        }

        /* ===== SECTION TITLE ===== */
        .section-title {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            margin: 44px 0 28px;
            flex-wrap: wrap;
            gap: 12px;
        }

        .section-title h2 {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            font-weight: 800;
            color: var(--ink);
            letter-spacing: -0.02em;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .section-title h2 i {
            color: var(--gold);
            font-size: 1.8rem;
        }

        .section-title a {
            color: var(--gold);
            font-weight: 600;
            text-decoration: none;
            border-bottom: 2px solid transparent;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .section-title a:hover {
            border-bottom-color: var(--gold);
            gap: 12px;
        }

        /* ===== PRODUCT GRID ===== */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 28px;
        }

        .product-card {
            background: white;
            border-radius: 32px;
            padding: 22px 18px 24px;
            box-shadow: var(--shadow-sm);
            border: 1px solid #f0ece4;
            transition: var(--transition);
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            position: relative;
        }

        .product-card:hover {
            transform: translateY(-8px);
            border-color: var(--gold);
            box-shadow: var(--shadow-hover);
        }

        .product-img {
            width: 100%;
            aspect-ratio: 1 / 1;
            border-radius: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 4rem;
            margin-bottom: 14px;
            transition: var(--transition);
            position: relative;
            overflow: hidden;
            background: var(--gold-bg);
        }

        .product-card:hover .product-img {
            transform: scale(1.02);
        }

        .product-img .real-pic {
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 5rem;
            border-radius: 24px;
            transition: var(--transition);
            background: linear-gradient(145deg, #fcf5ef, #f7ede5);
        }

        .product-img .real-pic.p1 { background: linear-gradient(135deg, #fce6d8, #f6d4c2); }
        .product-img .real-pic.p2 { background: linear-gradient(135deg, #ddf0e6, #c7e2d4); }
        .product-img .real-pic.p3 { background: linear-gradient(135deg, #fcf3dd, #f5e6c8); }
        .product-img .real-pic.p4 { background: linear-gradient(135deg, #e3eafe, #d1dbf5); }
        .product-img .real-pic.p5 { background: linear-gradient(135deg, #fce4e6, #f6d0d2); }
        .product-img .real-pic.p6 { background: linear-gradient(135deg, #def0fa, #c6dff0); }

        .badge-new {
            position: absolute;
            top: 14px;
            right: 14px;
            background: linear-gradient(135deg, #b8860b, #d4a843);
            color: white;
            padding: 5px 16px;
            border-radius: 40px;
            font-size: 0.7rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            box-shadow: 0 8px 16px -4px rgba(184, 134, 11, 0.4);
            z-index: 2;
        }

        .product-card h3 {
            font-size: 1.2rem;
            font-weight: 700;
            margin: 6px 0 4px;
            color: var(--ink);
            letter-spacing: -0.01em;
        }

        .product-card .price {
            font-size: 1.5rem;
            font-weight: 800;
            color: var(--ink);
            letter-spacing: -0.02em;
        }

        .product-card .price small {
            font-size: 0.9rem;
            font-weight: 400;
            color: var(--muted);
            text-decoration: line-through;
            margin-left: 10px;
        }

        .product-card .rating {
            color: #f5b342;
            margin: 8px 0 16px;
            letter-spacing: 2px;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .product-card .rating span {
            color: var(--muted);
            font-size: 0.85rem;
            letter-spacing: 0;
            font-weight: 500;
        }

        .btn-add {
            background: var(--accent);
            color: white;
            border: none;
            padding: 13px 24px;
            border-radius: 60px;
            font-weight: 600;
            font-size: 0.95rem;
            width: 100%;
            max-width: 190px;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            box-shadow: 0 8px 16px -6px rgba(26, 42, 58, 0.2);
        }

        .btn-add i {
            font-size: 1rem;
            transition: var(--transition);
        }

        .btn-add:hover {
            background: var(--gold);
            color: #1a1a1a;
            transform: translateY(-2px);
            box-shadow: 0 14px 24px -8px rgba(184, 134, 11, 0.35);
        }

        .btn-add:hover i {
            transform: rotate(90deg);
        }

        /* ===== LOCAL FLAVOR BANNER ===== */
        .local-banner {
            background: linear-gradient(135deg, #1a2a3a, #0f1a26);
            border-radius: 28px;
            padding: 28px 36px;
            margin: 48px 0 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
            color: white;
            border-left: 6px solid var(--gold);
        }

        .local-banner-content {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .local-banner-content i {
            font-size: 2.6rem;
            color: var(--gold-light);
        }

        .local-banner-content h3 {
            font-family: 'Playfair Display', serif;
            font-size: 1.6rem;
            font-weight: 700;
        }

        .local-banner-content p {
            opacity: 0.75;
            font-size: 0.95rem;
        }

        .local-banner .btn-gold {
            padding: 12px 28px;
            font-size: 0.9rem;
        }

        /* ===== FOOTER ===== */
        .store-footer {
            margin-top: 56px;
            padding-top: 28px;
            border-top: 2px solid #f0ece4;
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
            color: var(--ink-soft);
            font-size: 0.95rem;
        }

        .store-footer .social {
            display: flex;
            gap: 14px;
        }

        .store-footer .social i {
            font-size: 1.6rem;
            color: var(--muted);
            transition: var(--transition);
            cursor: pointer;
        }

        .store-footer .social i:hover {
            color: var(--gold);
            transform: translateY(-2px);
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 800px) {
            .store-wrapper {
                padding: 24px 18px 32px;
                border-radius: 32px;
            }
            .brand h1 { font-size: 1.8rem; }
            .brand-icon { font-size: 2rem; padding: 10px; }
            .hero-banner { padding: 36px 28px; }
            .hero-content h2 { font-size: 2rem; }
            .hero-banner::before { left: 28px; font-size: 0.6rem; }
            .feature-grid { grid-template-columns: 1fr 1fr; }
            .search-box { min-width: 180px; }
            .local-banner { flex-direction: column; text-align: center; }
            .local-banner-content { flex-direction: column; text-align: center; }
        }

        @media (max-width: 520px) {
            body { padding: 12px; }
            .feature-grid { grid-template-columns: 1fr; }
            .product-grid { grid-template-columns: 1fr 1fr; gap: 16px; }
            .header-actions { width: 100%; justify-content: space-between; }
            .profile span { display: none; }
            .cart-icon span { display: none; }
            .search-box { flex: 1; min-width: 120px; }
            .section-title h2 { font-size: 1.5rem; }
            .hero-content h2 { font-size: 1.6rem; }
        }
    </style>
</head>
<body>

<div class="store-wrapper">

    <!-- ===== HEADER ===== -->
    <header class="store-header">
        <div class="brand">
            <div class="brand-icon"><i class="fas fa-gem"></i></div>
            <div>
                <h1>Bengaluru <span>Luxe</span></h1>
                <div class="brand-tagline">Namma City · Premium Picks</div>
            </div>
        </div>
        <div class="header-actions">
            <div class="search-box">
                <input type="search" id="searchInput" placeholder="Search premium products..." aria-label="Search" />
                <button id="searchBtn"><i class="fas fa-search"></i></button>
            </div>
            <div class="cart-icon" id="cartBtn">
                <i class="fas fa-shopping-bag"></i>
                <span class="cart-badge" id="cartCount">4</span>
            </div>
            <div class="profile">
                <i class="fas fa-user-circle"></i>
                <span>Kumar</span>
            </div>
        </div>
    </header>

    <!-- ===== HERO BANNER ===== -->
    <div class="hero-banner">
        <div class="hero-content">
            <h2>Elevate your <span>Bengaluru</span> lifestyle</h2>
            <p>Premium picks curated for the discerning shopper. From Indiranagar to Whitefield — luxury essentials delivered to your doorstep.</p>
            <div class="hero-actions">
                <button class="btn-gold"><i class="fas fa-bolt"></i> Shop Collection</button>
                <button class="btn-outline"><i class="fas fa-tag"></i> View Offers</button>
            </div>
        </div>
    </div>

    <!-- ===== FEATURE CARDS ===== -->
    <section class="feature-grid">
        <div class="feature-card">
            <i class="fas fa-truck-fast"></i>
            <div><h4>Namma Delivery</h4><p>same‑day in Bengaluru</p></div>
        </div>
        <div class="feature-card">
            <i class="fas fa-rotate-left"></i>
            <div><h4>30‑Day Returns</h4><p>hassle‑free exchange</p></div>
        </div>
        <div class="feature-card">
            <i class="fas fa-shield-halved"></i>
            <div><h4>Secure Checkout</h4><p>256‑bit encryption</p></div>
        </div>
        <div class="feature-card">
            <i class="fas fa-tag"></i>
            <div><h4>Price Match</h4><p>best value guaranteed</p></div>
        </div>
    </section>

    <!-- ===== TRENDING PRODUCTS ===== -->
    <div class="section-title">
        <h2><i class="fas fa-fire"></i> Trending in Bengaluru</h2>
        <a href="#">View all <i class="fas fa-arrow-right"></i></a>
    </div>

    <div class="product-grid" id="trendingGrid">
        <!-- product 1 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p1">👟</div>
                <span class="badge-new">new</span>
            </div>
            <h3>Air Zoom Lite</h3>
            <div class="price">₹3,499 <small>₹5,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> <span>(4.8)</span></div>
            <button class="btn-add" data-id="1"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 2 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p2">🎧</div>
                <span class="badge-new">new</span>
            </div>
            <h3>Studio Pro ANC</h3>
            <div class="price">₹2,199 <small>₹3,499</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> <span>(5.0)</span></div>
            <button class="btn-add" data-id="2"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 3 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p3">⌚</div>
                <span class="badge-new">sale</span>
            </div>
            <h3>FitSmart Watch</h3>
            <div class="price">₹4,299 <small>₹6,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> <span>(4.7)</span></div>
            <button class="btn-add" data-id="3"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 4 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p4">💻</div>
                <span class="badge-new">hot</span>
            </div>
            <h3>UltraBook Air</h3>
            <div class="price">₹54,999 <small>₹69,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> <span>(4.9)</span></div>
            <button class="btn-add" data-id="4"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 5 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p5">📱</div>
                <span class="badge-new">trend</span>
            </div>
            <h3>Pixel 8 Pro</h3>
            <div class="price">₹72,999 <small>₹89,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> <span>(4.8)</span></div>
            <button class="btn-add" data-id="5"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 6 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p6">🖥️</div>
                <span class="badge-new">new</span>
            </div>
            <h3>Curve Monitor 32"</h3>
            <div class="price">₹22,499 <small>₹29,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> <span>(4.9)</span></div>
            <button class="btn-add" data-id="6"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>
    </div>

    <!-- ===== LOCAL BANNER ===== -->
    <div class="local-banner">
        <div class="local-banner-content">
            <i class="fas fa-map-pin"></i>
            <div>
                <h3>Proudly Bengaluru</h3>
                <p>Free delivery across Koramangala, Indiranagar, HSR & Whitefield</p>
            </div>
        </div>
        <button class="btn-gold"><i class="fas fa-location-dot"></i> Check Pincode</button>
    </div>

    <!-- ===== BESTSELLERS ===== -->
    <div class="section-title" style="margin-top: 48px;">
        <h2><i class="fas fa-crown"></i> Bestsellers</h2>
        <a href="#">More <i class="fas fa-arrow-right"></i></a>
    </div>

    <div class="product-grid" style="margin-bottom: 12px;" id="bestsellerGrid">
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic" style="background: linear-gradient(135deg, #fde7d9, #fad5bf);">☕</div>
            </div>
            <h3>Mug & Co.</h3>
            <div class="price">₹649 <small>₹899</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> <span>(4.6)</span></div>
            <button class="btn-add" data-id="7"><i class="fas fa-plus-circle"></i> Add</button>
        </div>
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic" style="background: linear-gradient(135deg, #dff0f5, #c5dfe8);">🪑</div>
            </div>
            <h3>Ergo Chair</h3>
            <div class="price">₹8,499 <small>₹11,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> <span>(4.9)</span></div>
            <button class="btn-add" data-id="8"><i class="fas fa-plus-circle"></i> Add</button>
        </div>
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic" style="background: linear-gradient(135deg, #f2e6d0, #e8d7b8);">🕶️</div>
            </div>
            <h3>Aviator Shades</h3>
            <div class="price">₹1,299 <small>₹1,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> <span>(5.0)</span></div>
            <button class="btn-add" data-id="9"><i class="fas fa-plus-circle"></i> Add</button>
        </div>
    </div>

    <!-- ===== FOOTER ===== -->
    <footer class="store-footer">
        <span>© 2026 Bengaluru Luxe — All rights reserved. Crafted with <i class="fas fa-heart" style="color: var(--gold);"></i> in Namma Bengaluru</span>
        <div class="social">
            <i class="fab fa-instagram"></i>
            <i class="fab fa-twitter"></i>
            <i class="fab fa-youtube"></i>
            <i class="fab fa-github"></i>
        </div>
    </footer>

</div>

<script>
    // ===== CART INTERACTION =====
    let cartCount = 4;
    const cartCountEl = document.getElementById('cartCount');
    const cartBtn = document.getElementById('cartBtn');

   
