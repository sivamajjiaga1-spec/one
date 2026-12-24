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
            --bg: #f7f5f0;
            --surface: #ffffff;
            --ink: #16181d;
            --ink-soft: #4a4f5a;
            --muted: #8e8e93;
            --accent: #c8102e;
            --accent-soft: #fceaea;
            --gold: #b8860b;
            --gold-light: #d4a843;
            --gold-bg: #faf6ec;
            --teal: #0f6b5c;
            --success: #2ecc71;
            --shadow-sm: 0 12px 30px -8px rgba(0, 0, 0, 0.05);
            --shadow-hover: 0 28px 48px -12px rgba(200, 16, 46, 0.12);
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
            box-shadow: 0 40px 90px -20px rgba(0, 0, 0, 0.09);
            padding: 36px 44px 48px;
            transition: var(--transition);
            border: 1px solid rgba(200, 16, 46, 0.08);
            position: relative;
            overflow: hidden;
        }

        .store-wrapper::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, var(--accent), var(--gold), var(--accent), var(--gold));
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
            color: var(--accent);
            background: var(--accent-soft);
            padding: 12px;
            border-radius: 26px;
            box-shadow: 0 8px 24px rgba(200, 16, 46, 0.12);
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
            color: var(--accent);
            background: white;
            padding: 2px 6px;
            border-radius: 20px;
            letter-spacing: 0.5px;
            border: 1px solid #f5c6c6;
        }

        .brand h1 {
            font-family: 'Playfair Display', serif;
            font-size: 2.4rem;
            font-weight: 800;
            letter-spacing: -0.02em;
            background: linear-gradient(145deg, #16181d, #2a2d34);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .brand h1 span {
            background: linear-gradient(135deg, var(--accent), #e63946);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .brand-tagline {
            font-size: 0.7rem;
            letter-spacing: 2.5px;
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
            background: var(--accent-soft);
            border-radius: 60px;
            padding: 6px 6px 6px 20px;
            border: 1px solid transparent;
            transition: var(--transition);
            min-width: 240px;
        }

        .search-box:focus-within {
            border-color: var(--accent);
            background: white;
            box-shadow: 0 0 0 4px rgba(200, 16, 46, 0.1);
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
            background: var(--accent);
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
            background: #a00d25;
            transform: scale(1.05);
        }

        .cart-icon {
            position: relative;
            font-size: 1.5rem;
            color: var(--ink);
            background: var(--accent-soft);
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
            border-color: var(--accent);
            background: white;
        }

        .cart-badge {
            background: var(--accent);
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
            background: var(--accent-soft);
            padding: 8px 20px 8px 14px;
            border-radius: 60px;
            font-weight: 500;
            color: var(--ink);
            border: 1px solid transparent;
            transition: var(--transition);
            cursor: pointer;
        }

        .profile:hover {
            border-color: var(--accent);
            background: white;
        }

        .profile i {
            font-size: 1.6rem;
            color: var(--accent);
        }

        /* ===== HERO / BANNER ===== */
        .hero-banner {
            background: linear-gradient(135deg, #16181d 0%, #2a2d34 100%);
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
            content: '';
            position: absolute;
            right: 0;
            top: 0;
            bottom: 0;
            width: 55%;
            background: url('https://images.unsplash.com/photo-1596176530529-78163a4f7af2?auto=format&fit=crop&w=1200&q=80') center/cover no-repeat;
            opacity: 0.28;
            mask-image: linear-gradient(to left, rgba(0,0,0,0.9), rgba(0,0,0,0));
            -webkit-mask-image: linear-gradient(to left, rgba(0,0,0,0.9), rgba(0,0,0,0));
            pointer-events: none;
        }

        .hero-banner::before {
            content: 'BENGALURU';
            position: absolute;
            top: 20px;
            left: 48px;
            font-size: 0.7rem;
            letter-spacing: 6px;
            color: rgba(200, 16, 46, 0.5);
            font-weight: 700;
            z-index: 2;
        }

        .hero-content {
            position: relative;
            z-index: 2;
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

        .btn-accent {
            background: linear-gradient(135deg, var(--accent), #e63946);
            color: white;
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
            box-shadow: 0 12px 24px -8px rgba(200, 16, 46, 0.4);
        }

        .btn-accent:hover {
            transform: translateY(-2px);
            box-shadow: 0 18px 32px -8px rgba(200, 16, 46, 0.5);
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
            background: rgba(212, 168, 67, 0.1);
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
            color: var(--accent);
            font-size: 1.8rem;
        }

        .section-title a {
            color: var(--accent);
            font-weight: 600;
            text-decoration: none;
            border-bottom: 2px solid transparent;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .section-title a:hover {
            border-bottom-color: var(--accent);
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
            padding: 0 0 24px;
            box-shadow: var(--shadow-sm);
            border: 1px solid #f0ece4;
            transition: var(--transition);
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .product-card:hover {
            transform: translateY(-8px);
            border-color: var(--accent);
            box-shadow: var(--shadow-hover);
        }

        .product-img {
            width: 100%;
            aspect-ratio: 4 / 3;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition);
            position: relative;
            overflow: hidden;
            background: var(--gold-bg);
        }

        .product-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: var(--transition);
            display: block;
        }

        .product-card:hover .product-img img {
            transform: scale(1.06);
        }

        .badge-new {
            position: absolute;
            top: 14px;
            right: 14px;
            background: linear-gradient(135deg, var(--accent), #e63946);
            color: white;
            padding: 5px 16px;
            border-radius: 40px;
            font-size: 0.7rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            box-shadow: 0 8px 16px -4px rgba(200, 16, 46, 0.4);
            z-index: 2;
        }

        .product-card h3 {
            font-size: 1.15rem;
            font-weight: 700;
            margin: 18px 18px 4px;
            color: var(--ink);
            letter-spacing: -0.01em;
        }

        .product-cat {
            font-size: 0.75rem;
            color: var(--muted);
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
        }

        .product-card .price {
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--ink);
            letter-spacing: -0.02em;
            margin-top: 8px;
        }

        .product-card .price small {
            font-size: 0.85rem;
            font-weight: 400;
            color: var(--muted);
            text-decoration: line-through;
            margin-left: 8px;
        }

        .product-card .rating {
            color: #f5b342;
            margin: 8px 0 16px;
            letter-spacing: 2px;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .product-card .rating span {
            color: var(--muted);
            font-size: 0.8rem;
            letter-spacing: 0;
            font-weight: 500;
        }

        .btn-add {
            background: var(--ink);
            color: white;
            border: none;
            padding: 13px 24px;
            border-radius: 60px;
            font-weight: 600;
            font-size: 0.9rem;
            width: 100%;
            max-width: 190px;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            box-shadow: 0 8px 16px -6px rgba(22, 24, 29, 0.2);
        }

        .btn-add i {
            font-size: 1rem;
            transition: var(--transition);
        }

        .btn-add:hover {
            background: var(--accent);
            transform: translateY(-2px);
            box-shadow: 0 14px 24px -8px rgba(200, 16, 46, 0.35);
        }

        .btn-add:hover i {
            transform: rotate(90deg);
        }

        /* ===== LOCAL FLAVOR BANNER ===== */
        .local-banner {
            background: linear-gradient(135deg, #0f6b5c, #0a4a40);
            border-radius: 28px;
            padding: 28px 36px;
            margin: 48px 0 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
            color: white;
            border-left: 6px solid var(--gold-light);
            position: relative;
            overflow: hidden;
        }

        .local-banner::after {
            content: '🌿';
            position: absolute;
            right: 20px;
            bottom: -10px;
            font-size: 6rem;
            opacity: 0.12;
            pointer-events: none;
        }

        .local-banner-content {
            display: flex;
            align-items: center;
            gap: 20px;
            position: relative;
            z-index: 1;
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
            opacity: 0.8;
            font-size: 0.95rem;
        }

        .local-banner .btn-accent {
            padding: 12px 28px;
            font-size: 0.9rem;
            position: relative;
            z-index: 1;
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
            color: var(--accent);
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
            .hero-banner::after { width: 100%; opacity: 0.15; }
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
                <button class="btn-accent"><i class="fas fa-bolt"></i> Shop Collection</button>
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
                <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=600&q=80" alt="Nike Air Zoom Lite sneaker" loading="lazy">
                <span class="badge-new">new</span>
            </div>
            <h3>Air Zoom Lite</h3>
            <div class="product-cat">Footwear</div>
            <div class="price">₹3,499 <small>₹5,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> <span>(4.8)</span></div>
            <button class="btn-add" data-id="1"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 2 -->
        <div class="product-card">
            <div class="product-img">
                <img src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80" alt="Studio Pro ANC headphones" loading="lazy">
                <span class="badge-new">new</span>
            </div>
            <h3>Studio Pro ANC</h3>
            <div class="product-cat">Audio</div>
            <div class="price">₹2,199 <small>₹3,499</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> <span>(5.0)</span></div>
            <button class="btn-add" data-id="2"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 3 -->
        <div class="product-card">
            <div class="product-img">
                <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=600&q=80" alt="FitSmart Watch" loading="lazy">
                <span class="badge-new">sale</span>
            </div>
            <h3>FitSmart Watch</h3>
            <div class="product-cat">Wearables</div>
            <div class="price">₹4,299 <small>₹6,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> <span>(4.7)</span></div>
            <button class="btn-add" data-id="3"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 4 -->
        <div class="product-card">
            <div class="product-img">
                <img src="https://images.unsplash.com/photo-1496181133206-80ce9b88a853?auto=format&fit=crop&w=600&q=80" alt="UltraBook Air laptop" loading="lazy">
                <span class="badge-new">hot</span>
            </div>
            <h3>UltraBook Air</h3>
            <div class="product-cat">Laptops</div>
            <div class="price">₹54,999 <small>₹69,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> <span>(4.9)</span></div>
            <button class="btn-add" data-id="4"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 5 -->
        <div class="product-card">
            <div class="product-img">
                <img src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=600&q=80" alt="Pixel 8 Pro smartphone" loading="lazy">
                <span class="badge-new">trend</span>
            </div>
            <h3>Pixel 8 Pro</h3>
            <div class="product-cat">Smartphones</div>
            <div class="price">₹72,999 <small>₹89,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> <span>(4.8)</span></div>
            <button class="btn-add" data-id="5"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 6 -->
        <div class="product-card">
            <div class="product-img">
                <img src="https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?auto=format&fit=crop&w=600&q=80" alt="Curve Monitor 32 inch" loading="lazy">
                <span class="badge-new">new</span>
            </div>
            <h3>Curve Monitor 32"</h3>
            <div class="product-cat">Displays</div>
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
        <button class="btn-accent"><i class="fas fa-location-dot"></i> Check Pincode</button>
    </div>

    <!-- ===== BESTSELLERS ===== -->
    <div class="section-title" style="margin-top: 48px;">
        <h2><i class="fas fa-crown"></i> Bestsellers</h2>
        <a href="#">More <i class="fas fa-arrow-right"></i></a>
    </div>

    <div class="product-grid" style="margin-bottom: 12px;" id="bestsellerGrid">
        <div class="product-card">
            <div class="product-img">
                <img src="https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?auto=format&fit=crop&w=600&q=80" alt="Coffee mug" loading="lazy">
            </div>
            <h3>Mug & Co.</h3>
            <div class="product-cat">Home</div>
            <div class="price">₹649 <small>₹899</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> <span>(4.6)</span></div>
            <button class="btn-add" data-id="7"><i class="fas fa-plus-circle"></i> Add</button>
        </div>
        <div class="product-card">
            <div class="product-img">
                <img src="https://images.unsplash.com/photo-1580480055273-228ff5388ef8?auto=format&fit=crop&w=600&q=80" alt="Ergonomic office chair" loading="lazy">
            </div>
            <h3>Ergo Chair</h3>
            <div class="product-cat">Furniture</div>
            <div class="price">₹8,499 <small>₹11,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i
