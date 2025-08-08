## php

<?php

require_once __DIR__ . '/functions/debug.php';

require_once __DIR__ . '/functions/settings.php';



// Set the page title

$pageTitle = 'Whiskaner - Professional Tools for Whisky Enthusiasts';



// Additional CSS for this page

// Additional CSS for this page

$additionalHead = '

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">

<link rel="stylesheet" href="style.css">

<link rel="stylesheet" href="/admin/assets/css/admin.css">

<link rel="stylesheet" href="/shared_app_functions/css/shared_styles.css">



<!-- PWA Metadata -->

<link rel="manifest" href="manifest.json">

<meta name="theme-color" content="#5d4a98">

<meta name="apple-mobile-web-app-capable" content="yes">

<meta name="apple-mobile-web-app-status-bar-style" content="black">

<meta name="apple-mobile-web-app-title" content="Whiskaner">

<link rel="apple-touch-icon" href="admin/assets/images/w.png">

<meta name="description" content="Discover the soul of every bottle with Whiskaner faster">

';

// Start output buffering to capture the content

ob_start();

?>



<!-- Main content starts here -->



<!-- Hero Section -->

<div class="hero-section">

    <!-- Background -->

    <div class="hero-bg">

        <img src="/admin/assets/images/hero.jpg" alt="Hero Background" class="hero-bg-img">

        <div class="hero-overlay"></div>

    </div>

    <div class="container position-relative">

        <div class="row align-items-center">

            <div class="col-lg-8 mx-auto text-center">

         <img src="/admin/assets/images/Logo2.png" alt="Whiskanner Logo" class="img-fluid mb-4" style="max-width: 340px;">               

                <!-- Main heading -->

                <h1 class="hero-title mb-4 mt-4">

                    Uncork the Legacy

                </h1>

                <!-- Subheading with highlight -->

                <div class="hero-subtitle mb-5">

                    Discover the soul of every bottle with Whiskaner

                    <span class="highlight">faster</span>

                </div>

                <!-- Description -->

                <p class="hero-description mb-8">

                   ...where history, flavor, and community converge in your whiskey journey.

                </p>

                <!-- CTA Buttons -->

                <div class="hero-cta">

                    <button class="cta-main me-3 modal-trigger">

                        Start Free

                    </button>

                    <button class="cta-secondary">

                        Explore APPS

                    </button>

                </div>

                <!-- Trust Indicators -->

                <div class="trust-badges mt-5">

                    <div class="badge-item">

                        <span class="badge-icon">🔒</span>

                        <span class="badge-text">No Credit Card Required</span>

                    </div>

                    <div class="badge-item">

                        <span class="badge-icon">⚡</span>

                        <span class="badge-text">Instant Setup</span>

                    </div>

                    <div class="badge-item">

                        <span class="badge-icon">🎯</span>

                        <span class="badge-text">14-Day Free Trial</span>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>



<!-- Problem & Solution Section -->

<section class="problem-solution">

    <div class="container">

        <!-- Header -->

        <div class="row justify-content-center">

            <div class="col-lg-8 text-center">

                <h2 class="section-title">

                    Why Choose Whiskaner?

                </h2>

                <p class="section-subtitle">

                    Embark on a journey of discovery, flavor, and fellowship—where every label scan unlocks a story, every sip reveals hidden tasting notes, and every shared recommendation brings you closer to kindred spirits

                </p>

            </div>

        </div>



        <!-- Tres tarjetas en la misma fila -->

        <div class="row mt-5 g-4">

            <!-- Scan & Identify Card -->

            <div class="col-md-4">

                <div class="pain-points-card">

                    <!-- Image Container -->

                    <div class="card-image-container problem-image">

                        <img src="/admin/assets/images/home21.png" alt="Scan & Identify Illustration" class="card-image">

                        <div class="image-overlay problem-overlay"></div>

                    </div>

                    <div class="card-content">

                        <div class="card-header text-center">

                            <span class="icon-wrapper solution">✨</span>

                            <h3>Scan &amp; Identify</h3>

                        </div>

                        <ul class="pain-points-list">

                            <li>Instant recognition of any whisky bottle with a quick scan of the label in 3 modes (photo-upload-write).</li>

                            <li>Save each scan directly to your personal tasting archive</li>

                            <li>Share discoveries with friends or keep them private for later exploration</li>

                            <li>Automatic retrieval of distillery history and tasting specifications. Pairings for unique experiences.</li>

                        </ul>

                    </div>

                </div>

            </div>



            <!-- Explore Stories Card -->

            <div class="col-md-4">

                <div class="pain-points-card solution-card">

                    <!-- Image Container -->

                    <div class="card-image-container solution-image">

                        <img src="/admin/assets/images/home22.png" alt="Explore Stories Illustration" class="card-image">

                        <div class="image-overlay solution-overlay"></div>

                    </div>

                    <div class="card-content">

                        <div class="card-header text-center">

                            <span class="icon-wrapper solution">✨</span>

                            <h3>Explore Stories</h3>

                        </div>

                        <ul class="pain-points-list">

                            <li>Dive into detailed tasting notes and the origins of rare distilleries</li>

                            <li>Uncover historical anecdotes and limited-edition releases from around the globe</li>

                            <li>Read user-submitted reviews and honest experiences from fellow enthusiasts</li>

                            <li>Bookmark favorite tales and build a custom “must-try” list for future tastings</li>

                        </ul>

                    </div>

                </div>

            </div>



            <!-- Join the Journey Card -->

            <div class="col-md-4">

                <div class="pain-points-card solution-card">

                    <!-- Image Container -->

                    <div class="card-image-container solution-image">

                        <img src="/admin/assets/images/home14.jpg" alt="Join the Journey Illustration" class="card-image">

                        <div class="image-overlay solution-overlay"></div>

                    </div>

                    <div class="card-content">

                        <div class="card-header text-center">

                            <span class="icon-wrapper solution">✨</span>

                            <h3>Join the Journey</h3>

                        </div>

                        <ul class="pain-points-list">

                            <li>Connect with fellow explorers to exchange live tasting notes and recommendations</li>

                            <li>Follow curated “whiskey trails” that unlock exclusive events and tastings</li>

                            <li>Track your personal whiskey map as you collect rare bottles and earn badges</li>

                            <li>Level up your status by contributing reviews, photos, and community ratings</li>

                        </ul>

                    </div>

                </div>

            </div>

        </div>

        <!-- Fin de la fila con tres tarjetas -->

    </div>

</section>



<!-- Benefits Grid (con más espacio arriba) -->

<section class="benefits-grid mt-5"> <!-- mt-5 agrega margen superior -->

    <div class="container">

        <div class="row justify-content-center">

            <div class="col-lg-8 text-center">

                <h2 class="section-title">

                    Whiskey by the Numbers

                </h2>

            </div>

        </div>

        <div class="row mt-5 g-4">

            <div class="col-lg-4">

                <div class="benefit-item text-center">

                    <div class="benefit-icon">💰</div>

                    <h4>$84.06B</h4>

                    <p>Global whiskey market value in 2024</p>

                </div>

            </div>

            <div class="col-lg-4">

                <div class="benefit-item text-center">

                    <div class="benefit-icon">⚡</div>

                    <h4>1994</h4>

                    <p>Year of the earliest recorded production in Scotland</p>

                </div>

            </div>

            <div class="col-lg-4">

                <div class="benefit-item text-center">

                    <div class="benefit-icon">📈</div>

                    <h4>3,384</h4>

                    <p>World's largest Scotch whisky collection</p>

                </div>

            </div>

        </div>

    </div>

</section>



<!-- App Showcase Section -->

<section id="app-showcase" class="app-showcase">

    <div class="container">

        <!-- Header -->

        <div class="row justify-content-center">

            <div class="col-lg-8 text-center">

                <h2 class="section-title">

                    Features Tailored for Whiskey Enthusiasts

                </h2>

                <p class="section-subtitle">

                    Start your adventure in this world of passion and flavor

                </p>

                <div class="value-proposition">

                    <span class="highlight-tag">Industry First</span>

                    <p class="lead-text">The only suite designed to transform prospects into long-term, high-value clients</p>

                </div>

            </div>

        </div>



        <!-- App Cards Container -->

        <div class="row mt-5 g-4">

            <!-- Marketing Content Card -->

            <div class="col-lg-4">

                <div class="app-card">

                    <div class="app-card-header">

                        <div class="app-icon">

                            <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">

                                <path d="M12 19l7-7 3 3-7 7-3-3z"></path>

                                <path d="M18 13l-1.5-7.5L2 2l3.5 14.5L13 18l5-5z"></path>

                                <path d="M2 2l7.586 7.586"></path>

                                <circle cx="11" cy="11" r="2"></circle>

                            </svg>

                        </div>

                        <div class="app-status">

                            <span class="status-badge free">Free</span>

                        </div>

                    </div>

                    <h3 class="app-title">Label Recognition</h3>

                    

                    <ul class="app-features">

                        <li>Point, scan, and unlock a world of whiskey knowledge in seconds.</li>

                        <li>Our AI-powered technology instantly identifies any label, revealing age, origin, rarity, and value.</li>

                        <li>Never wonder about a bottle again – whether you're shopping, dining, or exploring a friend's collection.</li>

                    </ul>

                    <div class="app-action">

                        <button class="try-now-btn modal-trigger">Try Now</button>

                    </div>

                </div>

            </div>



            <!-- Domain Validator Card -->

            <div class="col-lg-4">

                <div class="app-card">

                    <div class="app-card-header">

                        <div class="app-icon">

                            <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">

                                <path d="M12 2L2 7l10 5 10-5-10-5z"></path>

                                <path d="M2 17l10 5 10-5"></path>

                                <path d="M2 12l10 5 10-5"></path>

                            </svg>

                        </div>

                        <div class="app-status">

                            <span class="status-badge free">Free</span>

                        </div>

                    </div>

                    <h3 class="app-title">Dynamic Database</h3>

                    

                    <ul class="app-features">

                        <li>Access the world's most comprehensive whiskey knowledge base, featuring over 10,000 bottles.</li>

                        <li>our database, filter by flavor profile, price range, distillery history. Adding value to collectors who want to find their perfect match.</li>

                        <li>High-value professional data.</li>

                    </ul>

                    <div class="app-action">

                        <button class="try-now-btn modal-trigger">Try Now</button>

                    </div>

                </div>

            </div>



            <!-- Domain Generator Card -->

            <div class="col-lg-4">

                <div class="app-card">

                    <div class="app-card-header">

                        <div class="app-icon">

                            <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">

                                <path d="M12 2v6m0 12v2"></path>

                                <circle cx="12" cy="12" r="10"></circle>

                                <path d="M16.24 7.76l-2.12 2.12"></path>

                                <path d="M7.76 16.24l2.12-2.12"></path>

                                <path d="M12 14a2 2 0 100-4 2 2 0 000 4z"></path>

                            </svg>

                        </div>

                        <div class="app-status">

                            <span class="status-badge free">Free</span>

                        </div>

                    </div>

                    <h3 class="app-title">Historical Insights</h3>

                    

                    <ul class="app-features">

                        <li>Every bottle tells a story – from centuries-old distillery secrets to modern crafting innovations.</li>

                        <li>Descubra las personas, los lugares y las tradiciones fascinantes que hacen el mundo de cada whisky.</li>

                        <li>Centuries of tradition and passion to discover.</li>

                    </ul>

                    <div class="app-action">

                        <button class="try-now-btn modal-trigger">Try Now</button>

                    </div>

                </div>

            </div>

        </div>





        <!-- Bottom Banner -->

        <div class="row mt-5">

            <div class="col-12">

                <div class="coming-soon-banner">

                    <div class="banner-content">

                        <span class="soon-tag">Coming Soon</span>

                        <h3>More Powerful Tools in Development</h3>

                        <p>Our team is crafting new tools to help you acquire and retain more clients</p>

                    </div>

                </div>

            </div>

        </div>

    </div>



</section>



<!-- Enhanced How It Works Section -->

<section class="how-it-works">

    <div class="animated-bg"></div>



    <div class="container position-relative">

        <!-- Section Header -->

        <div class="row justify-content-center text-center mb-5">

            <div class="col-lg-8">

                <h2 class="section-title">Get Started in Minutes</h2>

                <p class="section-subtitle">No complex setup. No learning curve. Just results</p>

            </div>

        </div>



        <!-- Steps Grid -->

        <div class="steps-grid">

            <!-- Step 1 -->

            <div class="step-card" data-step="1">

                <div class="step-media">

                    <img src="/admin/assets/images/step1.png" alt="Create Account" class="step-image">

                    <div class="step-overlay"></div>

                    <div class="step-number">1</div>

                </div>

                <div class="step-content">

                    <div class="step-icon">

                        <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">

                            <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"></path>

                            <circle cx="9" cy="7" r="4"></circle>

                            <path d="M20 8v6"></path>

                            <path d="M23 11h-6"></path>

                        </svg>

                    </div>

                    <h3>Label Recognition</h3>

                    

                    <ul class="step-features">

                        <li>Point, scan, and unlock a world of whiskey knowledge in seconds.</li>

                        <li>Our AI-powered technology instantly identifies any label, revealing age, origin, rarity, and value.</li>

                        <li>Never wonder about a bottle again – whether you're shopping, dining, or exploring a friend's collection.</li>

                    </ul>

                </div>

            </div>



            <!-- Step 2 -->

            <div class="step-card" data-step="2">

                <div class="step-media">

                    <img src="/admin/assets/images/step2.png" alt="Choose Tools" class="step-image">

                    <div class="step-overlay"></div>

                    <div class="step-number">2</div>

                </div>

                <div class="step-content">

                    <div class="step-icon">

                        <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">

                            <path d="M12 2L2 7l10 5 10-5-10-5z"></path>

                            <path d="M2 17l10 5 10-5"></path>

                            <path d="M2 12l10 5 10-5"></path>

                        </svg>

                    </div>

                    <h3>Dynamic Database</h3>

                    

                    <ul class="step-features">

                        <li>Access the world's most comprehensive whiskey knowledge base, featuring over 10,000 bottles.</li>

                        <li>Our database, filter by flavor profile, price range, distillery history. Adding value to collectors who want to find their perfect match.</li>

                        <li>High-value professional data.</li>

                    </ul>

                </div>

            </div>



            <!-- Step 3 -->

            <div class="step-card" data-step="3">

                <div class="step-media">

                    <img src="/admin/assets/images/step3.png" alt="Get Results" class="step-image">

                    <div class="step-overlay"></div>

                    <div class="step-number">3</div>

                </div>

                <div class="step-content">

                    <div class="step-icon">

                        <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">

                            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>

                            <polyline points="22 4 12 14.01 9 11.01"></polyline>

                        </svg>

                    </div>

                    <h3>Get Results</h3>

                    <ul class="step-features">

                        <li>Whisky Name, Global Rating, Class, Country</li>

                        <li>Type, Distillery, Region, Distillery Founded</li>

                        <li>abv, Production Year, Price, Distillation Method</li>

                        <li>Barrel Type, Aging Time, Tasting Notes and much more</li>

                    </ul>

                </div>

            </div>

        </div>



        <!-- Quick Start CTA -->

        <div class="quick-start-cta">

            <div class="cta-content">

                <h3>Ready to Scan with Whiskaner?</h3>

                <p>Join thousands of successful whisky lovers today</p>

                <p>No Credit Card Required</p>

                <button class="cta-button modal-trigger">

                    Start Now - It's Free

                    <span class="button-glow"></span>

                </button>

            </div>

        </div>

    </div>

</section>



<!-- Pairing Guide Section -->

<section class="how-it-works">

  <div class="animated-bg"></div>



  <div class="container position-relative">

    <!-- Section Header -->

    <div class="row justify-content-center text-center mb-5">

      <div class="col-lg-8">

        <h2 class="section-title">Pairing Guide</h2>

        <p class="section-subtitle">Find the perfect companion for each whiskey style</p>

      </div>

    </div>



    <!-- Four pairing cards: 2 arriba, 2 debajo -->

    <div class="row g-4">

      <!-- Bourbon Pairing (Card 1) -->

      <div class="col-md-6">

        <div class="step-card" data-step="1">

          <div class="step-media">

            <img src="/admin/assets/images/bourbon.png" alt="Bourbon" class="step-image">

            <div class="step-overlay"></div>

            <div class="step-number">1</div>

          </div>

          <div class="step-content">

            <div class="step-icon">

              <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">

                <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"></path>

                <circle cx="9" cy="7" r="4"></circle>

                <path d="M20 8v6"></path>

                <path d="M23 11h-6"></path>

              </svg>

            </div>

            <h3>Bourbon</h3>

            <ul class="step-features">

              <li>Dark chocolate</li>

              <li>Pecan nuts</li>

              <li>BBQ ribs</li>

              <li>Apple pie</li>

            </ul>

            <a href="https://whiskaner.com/app1/pairings/bourbon2.php" class="btn btn-outline-warning mt-3 w-100">

              View Pairing

            </a>

          </div>

        </div>

      </div>



      <!-- Scotch Pairing (Card 2) -->

      <div class="col-md-6">

        <div class="step-card" data-step="2">

          <div class="step-media">

            <img src="/admin/assets/images/scotch.png" alt="Scotch" class="step-image">

            <div class="step-overlay"></div>

            <div class="step-number">2</div>

          </div>

          <div class="step-content">

            <div class="step-icon">

              <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">

                <path d="M12 2L2 7l10 5 10-5-10-5z"></path>

                <path d="M2 17l10 5 10-5"></path>

                <path d="M2 12l10 5 10-5"></path>

              </svg>

            </div>

            <h3>Scotch</h3>

            <ul class="step-features">

              <li>Blue cheese</li>

              <li>Smoked salmon</li>

              <li>Dark chocolate</li>

              <li>Dried fruits</li>

            </ul>

            <a href="https://whiskaner.com/app1/pairings/scotch.php" class="btn btn-outline-warning mt-3 w-100">

              View Pairing

            </a>

          </div>

        </div>

      </div>



      <!-- Irish Whiskey Pairing (Card 3) -->

      <div class="col-md-6">

        <div class="step-card" data-step="3">

          <div class="step-media">

            <img src="/admin/assets/images/irish.png" alt="Irish Whiskey" class="step-image">

            <div class="step-overlay"></div>

            <div class="step-number">3</div>

          </div>

          <div class="step-content">

            <div class="step-icon">

              <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">

                <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>

                <polyline points="22 4 12 14.01 9 11.01"></polyline>

              </svg>

            </div>

            <h3>Irish Whiskey</h3>

            <ul class="step-features">

              <li>Fresh oysters</li>

              <li>Cheddar cheese</li>

              <li>Salmon</li>

              <li>Caramel desserts</li>

            </ul>

            <a href="https://whiskaner.com/app1/pairings/irish.php" class="btn btn-outline-warning mt-3 w-100">

              View Pairing

            </a>

          </div>

        </div>

      </div>



      <!-- Japanese Whisky Pairing (Card 4) -->

      <div class="col-md-6">

        <div class="step-card" data-step="4">

          <div class="step-media">

            <img src="/admin/assets/images/japanese.png" alt="Japanese Whisky" class="step-image">

            <div class="step-overlay"></div>

            <div class="step-number">4</div>

          </div>

          <div class="step-content">

            <div class="step-icon">

              <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">

                <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"></path>

                <circle cx="9" cy="7" r="4"></circle>

                <path d="M20 8v6"></path>

                <path d="M23 11h-6"></path>

              </svg>

            </div>

            <h3>Japanese Whisky</h3>

            <ul class="step-features">

              <li>Sushi</li>

              <li>White chocolate</li>

              <li>Citrus fruits</li>

              <li>Seafood</li>

            </ul>

            <a href="https://whiskaner.com/app1/pairings/japanese.php" class="btn btn-outline-warning mt-3 w-100">

              View Pairing

            </a>

          </div>

        </div>

      </div>

    </div>

    <!-- End pairing cards -->

  </div>

</section>



    <!-- Fin de las 4 cajas, 2 arriba y 2 abajo -->

    

    <!-- Problem & Solution Section -->

<section class="problem-solution">

    <div class="container">

        <!-- Header -->

        <div class="row justify-content-center">

            <div class="col-lg-8 text-center">

                <h2 class="section-title">

                    Whiskaner's Blog

                </h2>

                <p class="section-subtitle">

                    Stories, insights and history behind every dram.Enter the fascinating world of Whisky. Find out about its curiosities, its history and its mystery. 

                </p>

            </div>

        </div>



 <!-- Tres tarjetas en la misma fila -->

<div class="row mt-5 g-4">

  <!-- Tarjeta 1 -->

  <div class="col-md-4">

    <a href="/app1/blog" class="card-link text-decoration-none d-block">

      <div class="pain-points-card solution-card">

        <!-- Image Container -->

        <div class="card-image-container solution-image">

          <img src="/app1/blog/assets/post1.jpg" alt="Join the Journey Illustration" class="card-image">

          <div class="image-overlay solution-overlay"></div>

        </div>

        <div class="card-content">

          <div class="card-header text-center">

            <span class="icon-wrapper solution">✨</span>

            <h5>Liquid Gold: The Birth of Whisky in Monastic Fires</h5>

          </div>

          <ul class="pain-points-list">

            <li>Before whisky was a drink, it was a medicine - and its roots are soaked in monastic mysticism and survival.</li>

          </ul>

        </div>

      </div>

    </a>

  </div>



  <!-- Tarjeta 2 -->

  <div class="col-md-4">

    <a href="/app1/blog" class="card-link text-decoration-none d-block">

      <div class="pain-points-card solution-card">

        <!-- Image Container -->

        <div class="card-image-container solution-image">

          <img src="/app1/blog/assets/post2.jpg" alt="Explore Stories Illustration" class="card-image">

          <div class="image-overlay solution-overlay"></div>

        </div>

        <div class="card-content">

          <div class="card-header text-center">

            <span class="icon-wrapper solution">✨</span>

            <h5>From Rebellion to Refinement: Whisky's Role in American</h5>

          </div>

          <ul class="pain-points-list">

            <li>Whisky wasn't just a drink - it was a political statement. Discover how distilling became a symbol of liberty.</li>

          </ul>

        </div>

      </div>

    </a>

  </div>



  <!-- Tarjeta 3 -->

  <div class="col-md-4">

    <a href="/app1/blog" class="card-link text-decoration-none d-block">

      <div class="pain-points-card solution-card">

        <!-- Image Container -->

        <div class="card-image-container solution-image">

          <img src="/app1/blog/assets/post3.jpg" alt="Deep Dive Illustration" class="card-image">

          <div class="image-overlay solution-overlay"></div>

        </div>

        <div class="card-content">

          <div class="card-header text-center">

            <span class="icon-wrapper solution">✨</span>

            <h5>Spirit of the heights: The evolution of the Single Malt</h5>

          </div>

          <ul class="pain-points-list">

            <li>Trace the journey from peaty beginnings to the refined drams that grace our glasses today.</li>

          </ul>

          </div>

      </div>

    </a>

  </div>

</div>

</section>



<!-- Testimonials Section -->

<section class="testimonials">

    <div class="testimonials-bg">

        <div class="glow-effect"></div>

    </div>



    <div class="container position-relative">

        <!-- Section Header -->

        <div class="row justify-content-center text-center mb-5">

            <div class="col-lg-8">

                <div class="testimonial-badge">

                    <span>⭐ Trusted by 10,000+  Whisky Lovers</span>

                </div>

                <h2 class="section-title">

                    Voices of Whiskey Devotees

                </h2>

                <p class="section-subtitle">

                    Join our community of enthusiasts who’ve unlocked deeper flavor profiles and unforgettable moments.

                </p>

            </div>

        </div>



        <!-- Testimonials Grid -->

        <div class="testimonials-grid">

            <!-- Testimonial 1 -->

            <div class="testimonial-card">

                <div class="quote-icon">❝</div>

                <p class="testimonial-text">

                    "I went from novice to knowledgeable collector in weeks. Whiskaner helped me discover rare bottles I never would have found and build a collection my friends envy!"

                </p>

                <div class="testimonial-author">

                    <div class="author-image">

                        <img src="/admin/assets/images/review-1.png" alt="Sarah Johnson">

                    </div>

                    <div class="author-info">

                        <h4>Sarah Johnson</h4>

                        <p>Dallas, TX, USA<br>Growth Pioneers</p>

                    </div>

                    <div class="rating">

                        <span>★★★★★</span>

                    </div>

                </div>

            </div>



            <!-- Testimonial 2 -->

            <div class="testimonial-card featured">

                <div class="quote-icon">❝</div>

                <p class="testimonial-text">

                    "My bar's whiskey sales increased 40% after training staff with Whiskaner. Customers love the stories and details we can now share about every pour."

                </p>

                <div class="testimonial-author">

                    <div class="author-image">

                        <img src="/admin/assets/images/review-2.png" alt="Michael Chen">

                    </div>

                    <div class="author-info">

                        <h4>Michael Chen</h4>

                        <p>Miami, FL, USA</p>

                    </div>

                    <div class="rating">

                        <span>★★★★★</span>

                    </div>

                </div>

            </div>



            <!-- Testimonial 3 -->

            <div class="testimonial-card">

                <div class="quote-icon">❝</div>

                <p class="testimonial-text">

                   "The recommendations are uncanny! Whiskaner suggested bottles that perfectly matched my taste profile. I've discovered hidden gems I now can't live without."

                </p>

                <div class="testimonial-author">

                    <div class="author-image">

                        <img src="/admin/assets/images/review-3.png" alt="Fred Rodriguez">

                    </div>

                    <div class="author-info">

                        <h4>Fred Rodriguez</h4>

                        <p>Medellín, Colombia</p>

                    </div>

                    <div class="rating">

                        <span>★★★★★</span>

                    </div>

                </div>

            </div>

        </div>



        <!-- Success Metrics -->

        <div class="success-metrics">

            <div class="metric">

                <span class="metric-value">10K+</span>

                <span class="metric-label">Active Users</span>

            </div>

            <div class="metric">

                <span class="metric-value">95%</span>

                <span class="metric-label">Satisfaction Rate</span>

            </div>

            <div class="metric">

                <span class="metric-value">2.5M+</span>

                <span class="metric-label">Content Pieces Generated</span>

            </div>

        </div>

    </div>

</section>





<!-- Final CTA Section -->

<section class="final-cta">

    <div class="cta-background">

        <div class="light-effect"></div>

    </div>



    <div class="container position-relative">

        <div class="cta-wrapper">

            <!-- Main Content -->

            <div class="row justify-content-center">

                <div class="col-lg-10 text-center">

                    <!-- Heading -->

                    <h2 class="cta-title">Join Whiskaner Today</h2>

                    <p class="cta-subtitle">Start using our tools for free</p>



                    <!-- Success Stats -->

                    <div class="success-stats">

                        <div class="stat-item">

                            <span class="stat-icon">🚀</span>

                            <span class="stat-number">10,000+</span>

                            <span class="stat-label">Whisky Brand</span>

                        </div>

                        <div class="stat-item">

                            <span class="stat-icon">⭐</span>

                            <span class="stat-number">98%</span>

                            <span class="stat-label">Satisfaction Rate</span>

                        </div>

                        <div class="stat-item">

                            <span class="stat-icon">📈</span>

                            <span class="stat-number">10x</span>

                            <span class="stat-label">Information Value</span>

                        </div>

                    </div>



                    <!-- Action Button -->

                    <div class="cta-action">

                        <button class="get-started-btn modal-trigger">

                            Get Started Now - It's Free

                            <span class="btn-sparkles">✨</span>

                        </button>

                        <p class="no-card-required">No Credit Card Required</p>

                    </div>



                    <!-- Trust Badges -->

                    <div class="trust-indicators">

                        <div class="trust-item">

                            <span class="trust-icon">🔒</span>

                            <span class="trust-text">Secure & Private</span>

                        </div>

                        <div class="trust-item">

                            <span class="trust-icon">⚡</span>

                            <span class="trust-text">Instant Access</span>

                        </div>

                        <div class="trust-item">

                            <span class="trust-icon">💪</span>

                            <span class="trust-text">Start Immediately</span>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </div>



</section>



<!-- Modern Glass Effect Modal HTML -->

<div class="modal-overlay" id="signupModal">

    <div class="modal-container">

        <div class="modal-content">

            <button class="close-btn" onclick="closeModal()">

                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">

                    <line x1="18" y1="6" x2="6" y2="18"></line>

                    <line x1="6" y1="6" x2="18" y2="18"></line>

                </svg>

            </button>



            <div class="modal-body">

                <!-- Header -->

                <div class="modal-header">

                    <div class="badge-container">

                        <img src="/admin/assets/images/blacklogo.png" width="80" height="80" alt="Exclusive Access" class="access-badge-img">

                    </div>

                    <p class="modal-subtitle">Join more than 10,000 Whisky Lovers and their history who enjoy our Whiskaner App.</p>

                </div>

                <!-- Form -->

                <form id="signupForm" class="signup-form">

                    <!-- Hidden timestamp field -->

                    <input type="hidden" id="form_timestamp" name="form_timestamp" value="">



                    <div class="form-group">

                        <input type="text" id="name" required placeholder="Your Name">

                    </div>

                    <div class="form-group">

                        <input type="email" id="email" required placeholder="Your Email">

                    </div>



                    <!-- Email confirmation field (honeypot) - looks legitimate but hidden from humans -->

                    <div class="form-group email-confirm-group">

                        <input type="email" id="email_confirm" name="email_confirm" placeholder="Confirm Your Email" autocomplete="off" tabindex="-1">

                    </div>



                    <button type="submit" class="signup-btn">

                        <span>Start For Free</span>

                        <div class="btn-glow"></div>

                    </button>

                </form>

                <!-- Trust Features -->

                <div class="trust-features">

                    <div class="trust-item">

                        <span class="trust-icon">✓</span>

                        <span>No Credit Card Required</span>

                    </div>

                    <div class="trust-item">

                        <span class="trust-icon">⚡</span>

                        <span>Instant Access</span>

                    </div>

                    <div class="trust-item">

                        <span class="trust-icon">🔒</span>

                        <span>Secure & Private</span>

                    </div>

                </div>

            </div>

        </div>

    </div>



</div>

</button>



<!-- Main content ends here -->



<?php

// Get the content from the output buffer

$content = ob_get_clean();

// Additional scripts for this page

$additionalScripts = '

<script src="script.js"></script>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>



<!-- PWA Installation Script -->

<script>

// Variables para controlar la instalación de la PWA

let deferredPrompt;



// Escuchar el evento beforeinstallprompt

window.addEventListener("beforeinstallprompt", (e) => {

    // Prevenir que Chrome muestre la mini-infobar

    e.preventDefault();

    // Guardar el evento para usarlo más tarde

    deferredPrompt = e;

});



// Agregar evento de clic al botón naranja existente

document.addEventListener("DOMContentLoaded", function() {

    // Buscar el botón naranja por su texto

    const buttons = document.querySelectorAll("button");

    let installButton = null;

    

    for (let button of buttons) {

        if (button.textContent.trim() === "Instalar App") {

            installButton = button;

            break;

        }

    }

    

    if (installButton) {

        installButton.addEventListener("click", async (e) => {

            // Prevenir el comportamiento predeterminado del botón

            e.preventDefault();

            

            // Si no hay evento guardado, mostrar mensaje

            if (!deferredPrompt) {

                showInstallMessage("La instalación no está disponible en este momento. Por favor, intente más tarde.");

                return;

            }



            try {

                // Mostrar el prompt de instalación

                deferredPrompt.prompt();

                // Esperar a que el usuario responda al prompt

                const { outcome } = await deferredPrompt.userChoice;

                

                // Registrar el resultado

                console.log(`User response to the install prompt: ${outcome}`);

                

                // Si el usuario acepta, mostrar mensaje de éxito

                if (outcome === "accepted") {

                    showInstallMessage("¡Gracias por instalar Whiskaner! La aplicación se está instalando.");

                } else {

                    // Si el usuario rechaza, mostrar mensaje

                    showInstallMessage("Instalación cancelada. Puedes instalar la aplicación más tarde.");

                }

                

                // Limpiar la variable deferredPrompt

                deferredPrompt = null;

            } catch (error) {

                console.error("Error al intentar instalar la PWA:", error);

                showInstallMessage("Ocurrió un error durante la instalación. Por favor, intente más tarde.");

            }

        });

    }

});



// Función para mostrar mensajes de instalación

function showInstallMessage(message) {

    // Crear el elemento de mensaje si no existe

    let messageElement = document.getElementById("install-message");

    

    if (!messageElement) {

        messageElement = document.createElement("div");

        messageElement.id = "install-message";

        messageElement.style.position = "fixed";

        messageElement.style.bottom = "80px";

        messageElement.style.left = "20px";

        messageElement.style.backgroundColor = "rgba(0, 0, 0, 0.8)";

        messageElement.style.color = "white";

        messageElement.style.padding = "15px";

        messageElement.style.borderRadius = "10px";

        messageElement.style.zIndex = "1000";

        messageElement.style.maxWidth = "300px";

        messageElement.style.boxShadow = "0 4px 8px rgba(0,0,0,0.2)";

        document.body.appendChild(messageElement);

    }

    

    // Actualizar el mensaje

    messageElement.textContent = message;

    

    // Mostrar el mensaje

    messageElement.style.display = "block";

    

    // Ocultar el mensaje después de 5 segundos

    setTimeout(() => {

        messageElement.style.display = "none";

    }, 5000);

}



// Registrar el service worker

if ("serviceWorker" in navigator) {

    window.addEventListener("load", () => {

        navigator.serviceWorker.register("/sw.js")

            .then(registration => {

                console.log("Service Worker registrado con éxito:", registration.scope);

            })

            .catch(error => {

                console.log("Error al registrar el Service Worker:", error);

            });

    });

}

</script>



<!-- PWA Message Styles -->

<style>



#install-message {

    position: fixed;

    bottom: 80px;

    left: 20px;

    background-color: rgba(0, 0, 0, 0.8);

    color: white;

    padding: 15px;

    border-radius: 10px;

    z-index: 1000;

    max-width: 300px;

    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);

    display: none;

    animation: fadeIn 0.3s ease;

    font-family: Arial, sans-serif;

    font-size: 14px;

}



@keyframes fadeIn {

    from { opacity: 0; transform: translateY(10px); }

    to { opacity: 1; transform: translateY(0); }

}



@media (max-width: 768px) {

    #install-button {

        padding: 10px 20px;

        font-size: 16px;

    }

    

    #install-message {

        max-width: 250px;

        font-size: 13px;

    }

}

</style>

';





// Include the layout template

include __DIR__ . '/layouts/layout_1.php';

?>



## scipt

// Modern Modal JavaScript

// Function to convert text to title case (first letter of each word capitalized, rest lowercase)
// Also normalizes spaces (removes extra spaces between words)
function toTitleCase(str) {
    if (!str) return str;

    // First, normalize spaces: trim and replace multiple spaces with a single space
    str = str.trim().replace(/\s+/g, ' ');

    // Split the string by spaces and handle each word
    return str
        .toLowerCase()
        .split(' ')
        .map(word => {
            // Capitalize the first letter of each word if it exists
            return word.charAt(0).toUpperCase() + word.slice(1);
        })
        .join(' ');
}

// Global modal functions
window.openModal = function () {
    const modal = document.getElementById('signupModal');
    if (modal) {
        modal.classList.add('is-active');
        modal.style.display = 'flex';
        document.body.style.overflow = 'hidden';
        
        // Set timestamp when modal opens
        const timestampField = document.getElementById('form_timestamp');
        if (timestampField) {
            timestampField.value = Date.now();
        }
    }
};

window.closeModal = function () {
    const modal = document.getElementById('signupModal');
    if (modal) {
        modal.classList.remove('is-active');
        modal.style.display = 'none';
        document.body.style.overflow = '';
    }
};

document.addEventListener('DOMContentLoaded', function () {
    console.log('DOM loaded, initializing modal functionality...');
    
    // Add explore button scroll functionality
    const exploreButton = document.querySelector('.cta-secondary');
    if (exploreButton) {
        exploreButton.addEventListener('click', function (e) {
            e.preventDefault();
            const showcaseSection = document.querySelector('#app-showcase');

            if (showcaseSection) {
                showcaseSection.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    }

    // Get modal elements
    const modal = document.getElementById('signupModal');
    const form = document.getElementById('signupForm');
    
    if (!modal) {
        console.error('Modal not found!');
        return;
    }
    
    if (!form) {
        console.error('Form not found!');
        return;
    }

    // Get all modal trigger buttons
    const modalTriggers = document.querySelectorAll('.modal-trigger');
    console.log('Found modal triggers:', modalTriggers.length);

    // Set timestamp when form is loaded
    const timestampField = document.getElementById('form_timestamp');
    if (timestampField) {
        timestampField.value = Date.now();
    }

    // Add title case formatting to the name input field
    const nameInput = document.getElementById('name');
    if (nameInput) {
        // Format name when user finishes typing (blur event)
        nameInput.addEventListener('blur', function () {
            this.value = toTitleCase(this.value);
        });

        // Also format name on input to provide immediate feedback
        nameInput.addEventListener('input', function () {
            // Only format if there's at least one space (indicating multiple words)
            // This prevents constant reformatting while typing the first word
            if (this.value.includes(' ')) {
                const cursorPosition = this.selectionStart;
                const valueLength = this.value.length;

                this.value = toTitleCase(this.value);

                // Restore cursor position, adjusting for any length changes
                const newLength = this.value.length;
                const newPosition = cursorPosition + (newLength - valueLength);
                this.setSelectionRange(newPosition, newPosition);
            }
        });
    }

    // Create notification container
    const notificationContainer = document.createElement('div');
    notificationContainer.className = 'notification-container';
    document.body.appendChild(notificationContainer);

    function showNotification(title, message, type = 'success') {
        const notification = document.createElement('div');
        notification.className = `notification ${type}`;
        notification.setAttribute('data-type', type);

        const iconSvg =
            type === 'success'
                ? `
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
            <polyline points="22 4 12 14.01 9 11.01"></polyline>
        </svg>`
                : `
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <circle cx="12" cy="12" r="10"></circle>
            <line x1="12" y1="8" x2="12" y2="12"></line>
            <line x1="12" y1="16" x2="12.01" y2="16"></line>
        </svg>`;

        notification.innerHTML = `
        <div class="notification-content">
            <div class="notification-icon">
                ${iconSvg}
            </div>
            <div class="notification-text">
                <h4 class="notification-title">${title}</h4>
                <p class="notification-message">${message}</p>
            </div>
        </div>
        <div class="notification-progress">
            <div class="notification-progress-bar"></div>
        </div>
    `;

        notificationContainer.appendChild(notification);

        // Trigger animation
        setTimeout(() => notification.classList.add('show'), 10);

        // Remove notification after 4 seconds
        setTimeout(() => {
            notification.classList.remove('show');
            setTimeout(() => notification.remove(), 400);
        }, 4000);
    }

    // Event listeners for modal triggers - using forEach
    modalTriggers.forEach((trigger, index) => {
        console.log(`Adding click listener to trigger ${index + 1}:`, trigger);
        trigger.addEventListener('click', function (e) {
            console.log('Modal trigger clicked!');
            e.preventDefault();
            e.stopPropagation();
            openModal();
        });
    });

    // Close modal handlers
    window.addEventListener('click', function (event) {
        if (event.target === modal) {
            closeModal();
        }
    });

    document.addEventListener('keydown', function (event) {
        if (event.key === 'Escape') {
            closeModal();
        }
    });

    // Form submission handler
    form.addEventListener('submit', async function (e) {
        e.preventDefault();

        const submitButton = this.querySelector('.signup-btn');
        const submitButtonSpan = submitButton.querySelector('span');
        const originalText = submitButtonSpan.textContent;

        // Get form values and ensure name is in title case
        const nameInput = document.getElementById('name');
        const emailInput = document.getElementById('email');
        const emailConfirmInput = document.getElementById('email_confirm');
        const timestampInput = document.getElementById('form_timestamp');

        // Apply title case formatting to name before submission
        if (nameInput) {
            nameInput.value = toTitleCase(nameInput.value);
        }

        const formData = {
            name: nameInput ? nameInput.value : '',
            email: emailInput ? emailInput.value : '',
            email_confirm: emailConfirmInput ? emailConfirmInput.value : '',
            form_timestamp: timestampInput ? timestampInput.value : Date.now()
        };

        try {
            submitButtonSpan.textContent = 'Sending...';
            submitButton.disabled = true;

            const response = await fetch('submit-form.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(formData)
            });

            // First check the response type
            const contentType = response.headers.get('content-type');
            if (!contentType || !contentType.includes('application/json')) {
                throw new Error('Server returned invalid response format. Expected JSON.');
            }

            // Try to parse the response as JSON
            let result;
            try {
                result = await response.json();
            } catch (e) {
                console.error('Failed to parse response:', e);
                throw new Error('Failed to parse server response');
            }

            // Check if response was ok after parsing JSON
            if (!response.ok) {
                throw new Error(result.message || `Server error: ${response.status}`);
            }

            if (result.success) {
                showNotification(
                    'Success! 🎉',
                    'Registration successful! Please check your email for access credentials.',
                    'success'
                );
                closeModal();
                form.reset();
            } else {
                throw new Error(result.message || 'Submission failed');
            }
        } catch (error) {
            console.error('Form submission error:', error);
            showNotification(
                'Oops! Something went wrong',
                error.message || 'There was a problem submitting the form. Please try again.',
                'error'
            );
        } finally {
            submitButtonSpan.textContent = originalText;
            submitButton.disabled = false;
        }
    });

    // Global click handler for dynamic triggers (backup method)
    document.addEventListener('click', function (event) {
        const trigger = event.target.closest('.modal-trigger');
        if (trigger) {
            console.log('Global click handler triggered!');
            event.preventDefault();
            event.stopPropagation();
            openModal();
        }
    });

    console.log('Modal initialization complete');
});
