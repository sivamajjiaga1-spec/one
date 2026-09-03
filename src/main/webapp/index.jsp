<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sivakumar Store — Modern E-Commerce</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Roboto, system-ui, -apple-system, sans-serif;
        }

        body {
            background: #f8faff;
            color: #1a2639;
            padding: 20px;
        }

        .store-wrapper {
            max-width: 1400px;
            margin: 0 auto;
            background: white;
            border-radius: 36px;
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.04);
            padding: 28px 34px 40px;
            transition: all 0.2s;
        }

        /* ---------- HEADER ---------- */
        .store-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            border-bottom: 2px solid #f0f4fe;
            padding-bottom: 20px;
            margin-bottom: 34px;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .brand i {
            font-size: 2.6rem;
            color: #c0825b;
            background: #f8efe9;
            padding: 12px;
            border-radius: 20px;
            box-shadow: 0 6px 16px rgba(192, 130, 91, 0.12);
        }

        .brand h1 {
            font-size: 2.3rem;
            font-weight: 700;
            background: linear-gradient(145deg, #1f2b3c, #0d1624);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: -0.3px;
        }

        .brand h1 span {
            background: linear-gradient(135deg, #c0825b, #a46644);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .header-actions {
            display: flex;
            gap: 18px;
            align-items: center;
        }

        .header-actions .cart-icon {
            position: relative;
            font-size: 1.6rem;
            color: #1f2b3c;
            background: #f0f4fe;
            padding: 10px 16px;
            border-radius: 40px;
            transition: 0.2s;
            cursor: default;
        }

        .cart-badge {
            background: #c0825b;
            color: white;
            font-size: 0.75rem;
            font-weight: 700;
            padding: 2px 10px;
            border-radius: 30px;
            margin-left: 6px;
        }

        .header-actions .profile {
            display: flex;
            align-items: center;
            gap: 10px;
            background: #f0f4fe;
            padding: 8px 20px 8px 14px;
            border-radius: 40px;
            font-weight: 500;
            color: #1f2b3c;
        }

        .profile i {
            font-size: 1.6rem;
            color: #c0825b;
        }

        /* ---------- NEW FEATURE GRID ---------- */
        .feature-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 20px;
            margin-bottom: 44px;
        }

        .feature-card {
            background: #fafcff;
            padding: 18px 16px;
            border-radius: 28px;
            display: flex;
            align-items: center;
            gap: 16px;
            transition: 0.25s ease;
            border: 1px solid #eef3fd;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.01);
        }

        .feature-card:hover {
            background: white;
            border-color: #c0825b;
            transform: translateY(-4px);
            box-shadow: 0 12px 28px -8px rgba(192, 130, 91, 0.10);
        }

        .feature-card i {
            font-size: 2.2rem;
            color: #c0825b;
            width: 48px;
            text-align: center;
        }

        .feature-card h4 {
            font-size: 1rem;
            font-weight: 600;
            color: #1a2639;
        }

        .feature-card p {
            font-size: 0.8rem;
            color: #5c6f89;
            margin-top: 2px;
        }

        /* ---------- SECTION TITLE ---------- */
        .section-title {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            margin: 40px 0 24px;
        }

        .section-title h2 {
            font-size: 1.8rem;
            font-weight: 600;
            color: #1a2639;
            letter-spacing: -0.2px;
        }

        .section-title h2 i {
            color: #c0825b;
            margin-right: 12px;
        }

        .section-title a {
            color: #c0825b;
            font-weight: 500;
            text-decoration: none;
            border-bottom: 2px solid transparent;
            transition: 0.2s;
        }

        .section-title a:hover {
            border-bottom-color: #c0825b;
        }

        /* ---------- PRODUCT GRID ---------- */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(235px, 1fr));
            gap: 28px;
        }

        .product-card {
            background: white;
            border-radius: 28px;
            padding: 20px 16px 20px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.01);
            border: 1px solid #ecf2fc;
            transition: all 0.25s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            position: relative;
        }

        .product-card:hover {
            transform: translateY(-8px);
            border-color: #c0825b;
            box-shadow: 0 20px 40px -12px rgba(192, 130, 91, 0.12);
        }

        .product-img {
            width: 100%;
            aspect-ratio: 1 / 1;
            border-radius: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 4rem;
            margin-bottom: 12px;
            transition: 0.2s;
            position: relative;
            overflow: hidden;
            background: #f5f9ff;
        }

        /* "real" image simulation with gradients & emoji */
        .product-img .real-pic {
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 4.8rem;
            background: linear-gradient(145deg, #fcf5ef, #f7ede5);
            border-radius: 24px;
        }

        .product-img .real-pic.p1 { background: linear-gradient(135deg, #fce6d8, #f6d4c2); }
        .product-img .real-pic.p2 { background: linear-gradient(135deg, #ddf0e6, #c7e2d4); }
        .product-img .real-pic.p3 { background: linear-gradient(135deg, #fcf3dd, #f5e6c8); }
        .product-img .real-pic.p4 { background: linear-gradient(135deg, #e3eafe, #d1dbf5); }
        .product-img .real-pic.p5 { background: linear-gradient(135deg, #fce4e6, #f6d0d2); }
        .product-img .real-pic.p6 { background: linear-gradient(135deg, #def0fa, #c6dff0); }

        .badge-new {
            position: absolute;
            top: 12px;
            right: 12px;
            background: #c0825b;
            color: white;
            padding: 4px 14px;
            border-radius: 40px;
            font-size: 0.7rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            background: linear-gradient(135deg, #c0825b, #a46644);
        }

        .product-card h3 {
            font-size: 1.2rem;
            font-weight: 600;
            margin: 6px 0 2px;
            color: #1a2639;
        }

        .product-card .price {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1f2b3c;
            letter-spacing: -0.2px;
        }

        .product-card .price small {
            font-size: 0.9rem;
            font-weight: 400;
            color: #7a8ba3;
            text-decoration: line-through;
            margin-left: 10px;
        }

        .product-card .rating {
            color: #f5b342;
            margin: 6px 0 14px;
            letter-spacing: 2px;
            font-size: 0.95rem;
        }

        .btn-add {
            background: #1f2b3c;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 60px;
            font-weight: 600;
            font-size: 0.95rem;
            width: 100%;
            max-width: 180px;
            cursor: default;
            transition: 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            background: linear-gradient(145deg, #1f2b3c, #111c2b);
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.02);
        }

        .btn-add i { font-size: 1rem; }
        .btn-add:hover {
            background: #c0825b;
            transform: scale(1.02);
            box-shadow: 0 12px 28px -6px rgba(192, 130, 91, 0.25);
        }

        /* ---------- FOOTER ---------- */
        .store-footer {
            margin-top: 56px;
            padding-top: 28px;
            border-top: 2px solid #f0f4fe;
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
            color: #40546b;
        }

        .store-footer .social i {
            font-size: 1.8rem;
            margin-right: 18px;
            color: #7a8ba3;
            transition: 0.2s;
            cursor: default;
        }

        .store-footer .social i:hover { color: #c0825b; }

        /* ---------- RESPONSIVE ---------- */
        @media (max-width: 700px) {
            .store-wrapper { padding: 20px 14px; }
            .brand h1 { font-size: 1.7rem; }
            .header-actions .profile span { display: none; }
            .feature-grid { grid-template-columns: 1fr 1fr; }
        }

        @media (max-width: 480px) {
            .feature-grid { grid-template-columns: 1fr; }
            .product-grid { grid-template-columns: 1fr 1fr; }
        }
    </style>
</head>
<body>

<div class="store-wrapper">

    <!-- ===== HEADER ===== -->
    <header class="store-header">
        <div class="brand">
            <i class="fas fa-store-alt"></i>
            <h1>Sivakumar <span>Store</span></h1>
        </div>
        <div class="header-actions">
            <div class="cart-icon">
                <i class="fas fa-shopping-bag"></i>
                <span class="cart-badge">4</span>
            </div>
            <div class="profile">
                <i class="fas fa-user-circle"></i>
                <span>Kumar</span>
            </div>
        </div>
    </header>

    <!-- ===== NEW FEATURE CARDS ===== -->
    <section class="feature-grid">
        <div class="feature-card">
            <i class="fas fa-truck-fast"></i>
            <div><h4>Free Delivery</h4><p>above ₹499</p></div>
        </div>
        <div class="feature-card">
            <i class="fas fa-rotate-left"></i>
            <div><h4>30 Days Return</h4><p>easy exchange</p></div>
        </div>
        <div class="feature-card">
            <i class="fas fa-shield-halved"></i>
            <div><h4>100% Secure</h4><p>trusted payment</p></div>
        </div>
        <div class="feature-card">
            <i class="fas fa-tag"></i>
            <div><h4>Best Price</h4><p>price match</p></div>
        </div>
    </section>

    <!-- ===== TRENDING PRODUCTS ===== -->
    <div class="section-title">
        <h2><i class="fas fa-fire"></i> Trending Now</h2>
        <a href="#">View all <i class="fas fa-arrow-right"></i></a>
    </div>

    <div class="product-grid">
        <!-- product 1 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p1">👟</div>
                <span class="badge-new">new</span>
            </div>
            <h3>Air Zoom Lite</h3>
            <div class="price">₹3,499 <small>₹5,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> 4.8</div>
            <button class="btn-add"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 2 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p2">🎧</div>
                <span class="badge-new">new</span>
            </div>
            <h3>Studio Pro ANC</h3>
            <div class="price">₹2,199 <small>₹3,499</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> 5.0</div>
            <button class="btn-add"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 3 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p3">⌚</div>
                <span class="badge-new">sale</span>
            </div>
            <h3>FitSmart Watch</h3>
            <div class="price">₹4,299 <small>₹6,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> 4.7</div>
            <button class="btn-add"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 4 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p4">💻</div>
                <span class="badge-new">hot</span>
            </div>
            <h3>UltraBook Air</h3>
            <div class="price">₹54,999 <small>₹69,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> 4.9</div>
            <button class="btn-add"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 5 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p5">📱</div>
                <span class="badge-new">trend</span>
            </div>
            <h3>Pixel 8 Pro</h3>
            <div class="price">₹72,999 <small>₹89,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> 4.8</div>
            <button class="btn-add"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>

        <!-- product 6 -->
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic p6">🖥️</div>
                <span class="badge-new">new</span>
            </div>
            <h3>Curve Monitor 32"</h3>
            <div class="price">₹22,499 <small>₹29,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> 4.9</div>
            <button class="btn-add"><i class="fas fa-plus-circle"></i> Add to cart</button>
        </div>
    </div>

    <!-- ===== BESTSELLERS (extra row) ===== -->
    <div class="section-title" style="margin-top: 48px;">
        <h2><i class="fas fa-crown"></i> Bestsellers</h2>
        <a href="#">More <i class="fas fa-arrow-right"></i></a>
    </div>

    <div class="product-grid" style="margin-bottom: 12px;">
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic" style="background: linear-gradient(135deg, #fde7d9, #fad5bf);">☕</div>
            </div>
            <h3>Mug & Co.</h3>
            <div class="price">₹649 <small>₹899</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i> 4.6</div>
            <button class="btn-add"><i class="fas fa-plus-circle"></i> Add</button>
        </div>
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic" style="background: linear-gradient(135deg, #dff0f5, #c5dfe8);">🪑</div>
            </div>
            <h3>Ergo Chair</h3>
            <div class="price">₹8,499 <small>₹11,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> 4.9</div>
            <button class="btn-add"><i class="fas fa-plus-circle"></i> Add</button>
        </div>
        <div class="product-card">
            <div class="product-img">
                <div class="real-pic" style="background: linear-gradient(135deg, #f2e6d0, #e8d7b8);">🕶️</div>
            </div>
            <h3>Aviator Shades</h3>
            <div class="price">₹1,299 <small>₹1,999</small></div>
            <div class="rating"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i> 5.0</div>
            <button class="btn-add"><i class="fas fa-plus-circle"></i> Add</button>
        </div>
    </div>

    <!-- ===== FOOTER ===== -->
    <footer class="store-footer">
        <span>© 2026 Sivakumar Store — All rights reserved.</span>
        <div class="social">
            <i class="fab fa-instagram"></i>
            <i class="fab fa-twitter"></i>
            <i class="fab fa-youtube"></i>
            <i class="fab fa-github"></i>
        </div>
    </footer>

</div>

</body>
</html>
