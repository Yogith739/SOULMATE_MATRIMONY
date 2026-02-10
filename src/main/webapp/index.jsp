<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.*, com.soulnest.dao.*, java.util.*" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>SoulNest Matrimony - Find Your Perfect Soulmate</title>
            <link rel="stylesheet" href="css/style.css?v=3.0">
            <link
                href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Great+Vibes&family=Montserrat:wght@400;700;800&display=swap"
                rel="stylesheet">
        </head>

        <body>
            <!-- Live Falling Hearts Decoration -->
            <div class="heart-rain" id="heartRain"></div>
            <!-- Top Slider Indicator (Matching Screenshot top-right) -->
            <div style="position: absolute; top: 40px; right: 8%; z-index: 1001; display: flex; gap: 8px;">
                <div style="width: 40px; height: 4px; background: var(--primary); border-radius: 2px;"></div>
                <div style="width: 40px; height: 4px; background: rgba(255,255,255,0.3); border-radius: 2px;"></div>
                <div style="width: 40px; height: 4px; background: rgba(255,255,255,0.3); border-radius: 2px;"></div>
                <div style="width: 40px; height: 4px; background: rgba(255,255,255,0.3); border-radius: 2px;"></div>
            </div>

            <nav>
                <ul>
                    <li><a href="index.jsp" class="active">Home</a></li>
                    <li><a href="#features">Features</a></li>
                    <li><a href="#profiles">Featured Profiles</a></li>
                    <li><a href="#stories">Success Stories</a></li>

                    <li><a href="#about">About Us</a></li>
                    <li><a href="#faq">FAQ</a></li>
                </ul>
            </nav>

            <div class="hero">
                <div class="hero-overlay"></div>
                <div class="slider">
                    <div class="slide active"
                        style="background-image: url('https://images.unsplash.com/photo-1583939003579-730e3918a45a?ixlib=rb-1.2.1&auto=format&fit=crop&w=1920&q=80');">
                    </div>
                    <div class="slide"
                        style="background-image: url('https://images.unsplash.com/photo-1511285560929-80b456fea0bc?ixlib=rb-1.2.1&auto=format&fit=crop&w=1920&q=80');">
                    </div>
                </div>

                <div class="hero-content" style="width: 100%; text-align: center; right: 0; padding: 0 5%;">
                    <div class="lumi-branding" style="align-items: center; padding-right: 0;">
                        <div class="logo" style="font-size: 5rem; color: white;">soul<span>nest</span></div>
                        <div
                            style="margin-top: -10px; color: #fff; font-size: 1rem; letter-spacing: 5px; font-weight: 400; text-transform: uppercase; font-family: var(--modern-font);">
                            Bridging Hearts... Forever.
                        </div>
                    </div>

                    <div style="margin-top: 4rem;">
                        <p
                            style="font-family: var(--elegant-font); font-size: 3.5rem; color: white; margin-bottom: -1rem; text-shadow: 2px 2px 10px rgba(0,0,0,0.3);">
                            A Revolution in Love</p>
                        <h1
                            style="font-size: 6rem; font-weight: 800; color: white; letter-spacing: -2px; text-transform: uppercase; font-family: var(--modern-font); line-height: 0.9;">
                            WELCOME TO SOULNEST
                        </h1>
                    </div>

                    <div style="margin-top: 5rem; display: flex; justify-content: center; gap: 2rem;">
                        <a href="register.jsp" class="btn btn-primary">Book Your Soulmate Today →</a>
                        <a href="login.jsp" class="btn"
                            style="color: white; border: 2px solid white; padding: 1rem 2.8rem;">Login</a>
                    </div>
                </div>
            </div>

            <section id="features" style="padding: 6rem 10%; position: relative; overflow: hidden;">
                <div style="text-align: center; margin-bottom: 4rem; position: relative; z-index: 2;">
                    <h2>Why Choose SoulNest?</h2>
                    <p style="color: #666; font-size: 1.2rem; margin-top: 1rem;">Experience the most transparent,
                        affordable, and loving matrimony service.</p>
                </div>

                <div class="profile-grid" style="position: relative; z-index: 2;">
                    <!-- Card 1 -->
                    <div class="feature-card">
                        <div class="feature-icon-box">🛡️</div>
                        <h3
                            style="font-size: 1.6rem; margin-bottom: 1rem; color: #e53e3e; font-family: 'Playfair Display', serif;">
                            Verified Profiles</h3>
                        <p style="color: #666; font-size: 0.95rem; line-height: 1.6;">Every profile goes through a
                            strict
                            manual verification process to ensure 100% authenticity and safety for your heart.</p>
                    </div>

                    <!-- Card 2 -->
                    <div class="feature-card">
                        <div class="feature-icon-box">🔍</div>
                        <h3
                            style="font-size: 1.6rem; margin-bottom: 1rem; color: #e53e3e; font-family: 'Playfair Display', serif;">
                            Smart Matching</h3>
                        <p style="color: #666; font-size: 0.95rem; line-height: 1.6;">Our advanced algorithms find the
                            most
                            compatible matches based on your specific lifestyle, values, and education.</p>
                    </div>

                    <!-- Card 3 -->
                    <div class="feature-card">
                        <div class="feature-icon-box">🔒</div>
                        <h3
                            style="font-size: 1.6rem; margin-bottom: 1rem; color: #e53e3e; font-family: 'Playfair Display', serif;">
                            Complete Privacy</h3>
                        <p style="color: #666; font-size: 0.95rem; line-height: 1.6;">You have full control over your
                            photos
                            and contact information. Your security is our top priority always.</p>
                    </div>
                </div>
            </section>

            <!-- NEW: Meet SoulNest Section -->
            <section class="meet-section">
                <div class="meet-content">
                    <h2>Meet SoulNest: Revolutionizing Indian Matrimony for Just <span
                            style="color: var(--primary);">₹199</span></h2>
                    <h3>No Hefty Packages. No Sales Calls. Only Single Contact Purchase.</h3>
                    <p>Say goodbye to hefty subscriptions, relentless sales calls, and spending thousands. Join India's
                        fastest-growing matrimony app for just ₹199. As the best matrimony site in India, SoulNest
                        offers a
                        curated selection of profiles tailored to your preferences, ensuring a personalized and
                        stress-free
                        experience.</p>

                    <div style="display: flex; gap: 15px;">
                        <a href="#"><img
                                src="https://upload.wikimedia.org/wikipedia/commons/3/3c/Download_on_the_App_Store_Badge.svg"
                                height="45"></a>
                        <a href="#"><img
                                src="https://upload.wikimedia.org/wikipedia/commons/7/78/Google_Play_Store_badge_EN.svg"
                                height="45"></a>
                    </div>
                </div>
                <div class="collage">
                    <!-- Indian Wedding Couple -->
                    <img src="images/collage_1.png" alt="Indian Wedding Couple">
                    <!-- Wedding Rituals -->
                    <img src="images/collage_2.png" alt="Wedding Rituals">
                    <!-- Indian Bride -->
                    <img src="images/collage_3.png" alt="Indian Bride">
                    <!-- Wedding Mandap -->
                    <img src="images/collage_4.png" alt="Wedding Mandap">
                </div>
            </section>

            <!-- NEW: Like Love Live Section -->
            <section class="lll-section">
                <div class="lll-bg-text">Like ❤ Love ❤ Live</div>
                <div class="lll-content">
                    <h2 style="font-size: 3rem; margin-bottom: 1rem;">Let The First Move</h2>
                    <h2 style="font-size: 3rem; color: var(--primary); margin-bottom: 2rem;">Be Yours!</h2>
                    <p style="max-width: 800px; margin: 0 auto; color: var(--gray);">Your quest for love just got easier
                        with SoulNest, the top matrimony app in India. Connect, chat, and explore a vast pool of
                        verified
                        profiles tailored to your background and interests.</p>
                </div>
            </section>

            <!-- NEW: Featured Profiles Section (Separated into Brides and Grooms) -->
            <section id="profiles" class="featured-section">
                <div class="section-divider"><span>❤❤❤</span></div>
                <h2 style="font-family: 'Playfair Display', serif; font-size: 2.5rem; margin-bottom: 3rem;">Featured
                    Brides
                </h2>
                <div class="profile-grid" style="margin-bottom: 5rem;">
                    <!-- Bride 1 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/bride1.jpg');"></div>
                    </div>
                    <!-- Bride 2 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/bride2.jpg');"></div>
                    </div>
                    <!-- Bride 3 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/bride3.jpg');"></div>
                    </div>
                    <!-- Bride 4 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/bride4.jpg');"></div>
                    </div>
                    <!-- Bride 5 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/bride5.jpg');"></div>
                    </div>
                    <!-- Bride 6 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/bride6.jpg');"></div>
                    </div>
                    <!-- Bride 7 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/bride7.jpg');"></div>
                    </div>
                    <!-- Bride 8 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/bride8.jpg');"></div>
                    </div>
                </div>

                <div class="section-divider"><span>❤❤❤</span></div>
                <h2 style="font-family: 'Playfair Display', serif; font-size: 2.5rem; margin-bottom: 3rem;">Featured
                    Grooms
                </h2>
                <div class="profile-grid">
                    <!-- Groom 1 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/groom1.jpg');"></div>
                    </div>
                    <!-- Groom 2 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/groom2.jpg');"></div>
                    </div>
                    <!-- Groom 3 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/groom3.jpg');"></div>
                    </div>
                    <!-- Groom 4 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/groom4.jpg');"></div>
                    </div>
                    <!-- Groom 5 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/groom5.jpg');"></div>
                    </div>
                    <!-- Groom 6 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/groom6.jpg');"></div>
                    </div>
                    <!-- Groom 7 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/groom7.jpg');"></div>
                    </div>
                    <!-- Groom 8 -->
                    <div class="lumi-card">
                        <div class="lumi-card-img" style="background-image: url('images/groom8.jpg');"></div>
                    </div>
                </div>
            </section>

            <!-- Dynamic Success Stories Section -->
            <section id="stories" class="success-section" style="padding: 100px 5%; background: #fffafb;">
                <div class="section-divider"><span>❤❤❤</span></div>
                <h2
                    style="font-family: 'Great Vibes', cursive; font-size: 4rem; text-align: center; margin-bottom: 50px; color: #e63946;">
                    Our Happy Couples</h2>

                <div style="display: flex; flex-direction: column; gap: 40px; max-width: 1000px; margin: 0 auto;">
                    <% SuccessStoryDAO ssDAO=new SuccessStoryDAO(); List<SuccessStory> topStories =
                        ssDAO.getAllStories("APPROVED");
                        if (topStories == null || topStories.isEmpty()) {
                        %>
                        <!-- Default Stories if none in DB -->
                        <div class="success-container"
                            style="background: white; border-radius: 40px; overflow: hidden; display: flex; box-shadow: 0 20px 40px rgba(0,0,0,0.05); border: 1px solid #ffe4e6;">
                            <div class="success-img"
                                style="width: 50%; min-height: 400px; background-image: url('images/success2.jpg'); background-size: cover; background-position: center;">
                            </div>
                            <div class="success-text"
                                style="width: 50%; padding: 60px; display: flex; flex-direction: column; justify-content: center;">
                                <h2 style="font-size: 2.5rem; color: #1a1a1a; margin-bottom: 15px;">Arjun & Priya</h2>
                                <p style="font-size: 1.1rem; color: #666; font-style: italic; line-height: 1.8;">"We
                                    found
                                    each other through SoulNest. The journey was smooth and the platform made it so easy
                                    to
                                    connect with someone who shared my values. Truly grateful!"</p>
                            </div>
                        </div>
                        <% } else { for (SuccessStory s : topStories) { String sPic=(s.getPhotoPath() !=null &&
                            !s.getPhotoPath().isEmpty()) ? s.getPhotoPath() : "images/success1.png" ; %>
                            <div class="success-container"
                                style="background: white; border-radius: 40px; overflow: hidden; display: flex; box-shadow: 0 20px 40px rgba(0,0,0,0.05); border: 1px solid #ffe4e6;">
                                <div class="success-img"
                                    style="width: 50%; min-height: 400px; background-image: url('<%= sPic %>'); background-size: cover; background-position: center;">
                                </div>
                                <div class="success-text"
                                    style="width: 50%; padding: 60px; display: flex; flex-direction: column; justify-content: center;">
                                    <h2 style="font-size: 2.5rem; color: #1a1a1a; margin-bottom: 15px;">
                                        <%= s.getPartnerName() %>
                                    </h2>
                                    <p style="font-size: 1.1rem; color: #666; font-style: italic; line-height: 1.8;">"
                                        <%= s.getStoryText() %>"</p>
                                </div>
                            </div>
                            <% } } %>
                </div>
            </section>

            <!-- NEW: Re-designed Professional About Us Section -->
            <section id="about" class="about-lux-section">
                <div class="about-hero">
                    <div class="about-hero-content">
                        <h1>SoulNest - Where <span class="highlight">Meaningful Matches</span> Begin</h1>
                        <h3 class="red-text">Why Choose SoulNest Over Traditional Matrimony Sites?</h3>
                        <p class="tagline">No subscriptions, no sales pressure, verified profiles</p>

                        <div class="about-us-box">
                            <h2>About Us</h2>
                            <p>Welcome to SoulNest, where finding your perfect match is simple, secure, and stress-free.
                                We
                                believe that genuine connections deserve a platform built on trust, transparency, and a
                                modern approach to matchmaking. At SoulNest, you're in control - no hefty packages, no
                                unwanted sales calls - just real profiles, real conversations, and real possibilities.
                            </p>
                        </div>
                    </div>
                    <div class="about-hero-image" style="background-image: url('images/success2.jpg');"></div>
                </div>

                <div class="about-values-section">
                    <div class="values-header">
                        <h2 class="values-title">Why SoulNest Matters</h2>
                        <p class="values-intro">Marriage is one of life's most important decisions, and SoulNest is here
                            to
                            make the journey smoother. We connect people across diverse backgrounds, ensuring you find a
                            compatible match within your cultural and personal preferences.</p>
                    </div>

                    <div class="values-grid">
                        <div class="value-card">
                            <div class="value-card-img" style="background-image: url('images/success1.png');"></div>
                            <div class="value-card-body">
                                <h3>What SoulNest Values</h3>
                                <p>At SoulNest, we value authenticity, trust, and inclusivity. We understand that
                                    marriage
                                    is deeply personal, which is why our platform is designed to respect diverse
                                    backgrounds
                                    and traditions.</p>
                            </div>
                        </div>
                        <div class="value-card">
                            <div class="value-card-img" style="background-image: url('images/about_values_new.jpg');">
                            </div>
                            <div class="value-card-body">
                                <h3>Why SoulNest Matters</h3>
                                <p>Our platform empowers you to take charge of your journey. With a focus on verified
                                    profiles and zero sales pressure, we ensure your experience is genuine and focused
                                    on
                                    finding "the one".</p>
                            </div>
                        </div>
                        <div class="value-card">
                            <div class="value-card-body" style="padding-top: 0;">
                                <div class="value-card-img" style="background-image: url('images/about_values3.jpg');">
                                </div>
                                <h3>How SoulNest Works</h3>
                                <p>SoulNest makes matchmaking effortless. Browse verified profiles and take charge of
                                    your
                                    journey by reaching out when you're ready - no forced commitments or hidden fees.
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- NEW: FAQ Section -->
            <section id="faq" class="faq-section">
                <div class="faq-container">
                    <div class="faq-header">
                        <h2 class="values-title">Frequently Asked Questions</h2>
                        <p class="values-intro">Find answers to common questions about SoulNest Matrimony and how we
                            help
                            you find your soulmate.</p>
                    </div>

                    <div class="faq-grid">
                        <div class="faq-item">
                            <div class="faq-question">Is SoulNest really just ₹199? <span class="faq-icon">+</span>
                            </div>
                            <div class="faq-answer">
                                <p>Yes! Our mission is to make finding a life partner affordable for everyone. For just
                                    ₹199, you get full access to verified profiles and all basic features without any
                                    hidden
                                    costs or recurring subscriptions.</p>
                            </div>
                        </div>

                        <div class="faq-item">
                            <div class="faq-question">How do you verify profiles? <span class="faq-icon">+</span></div>
                            <div class="faq-answer">
                                <p>We use a combination of AI-driven tools and manual verification to ensure that every
                                    profile on SoulNest is genuine. We encourage users to verify their accounts using
                                    Aadhaar for a higher level of trust.</p>
                            </div>
                        </div>

                        <div class="faq-item">
                            <div class="faq-question">What makes SoulNest different from other sites? <span
                                    class="faq-icon">+</span></div>
                            <div class="faq-answer">
                                <p>Unlike traditional sites, we don't have pushy sales teams or confusing subscription
                                    plans. We offer professional-grade matchmaking at a revolutionary price, focused
                                    entirely on user trust and transparency.</p>
                            </div>
                        </div>

                        <div class="faq-item">
                            <div class="faq-question">Is my data safe on SoulNest? <span class="faq-icon">+</span></div>
                            <div class="faq-answer">
                                <p>Absolutely. We prioritize your privacy and use industry-standard encryption to
                                    protect
                                    your data. You have full control over who can see your photos and contact
                                    information.
                                </p>
                            </div>
                        </div>

                        <div class="faq-item">
                            <div class="faq-question">How do I get started? <span class="faq-icon">+</span></div>
                            <div class="faq-answer">
                                <p>Simply click on the "Register Now" button, fill in your details, upload your best
                                    photo,
                                    and complete the verification. Once approved, you can start browsing profiles
                                    immediately!</p>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <footer style="background: #111; padding: 4rem 10%; color: white;">
                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <div style="font-size: 1.5rem; font-weight: 700;">SOUL<span
                            style="color: var(--primary);">NEST</span>
                    </div>
                    <p style="color: #888;">&copy; 2026 SoulNest Matrimony. All rights reserved. | <a href="#"
                            style="color: #888; text-decoration: none;">Privacy Policy</a></p>
                </div>
            </footer>

            <!-- Login Gate Modal -->
            <div id="loginGateModal" class="modal-overlay">
                <div class="modal-content">
                    <span class="close-modal">&times;</span>
                    <div class="modal-header-decoration">
                        ❤
                    </div>

                    <div class="modal-profile-img" id="modalProfileImg"></div>

                    <h3 id="modalProfileName" class="modal-profile-name"></h3>
                    <p id="modalProfileDetails" class="modal-profile-details"></p>

                    <div class="modal-cta-box">
                        <p class="modal-cta-text">To know more about this profile, please login to SoulNest Matrimony.
                        </p>

                        <a href="login.jsp" class="btn btn-primary"
                            style="display: block; width: 100%; margin-bottom: 10px; text-decoration: none; text-align: center;">Login
                            Now</a>
                        <p style="font-size: 0.9rem; color: #888;">Don't have an account? <a href="register.jsp"
                                style="color: var(--primary);">Register Free</a></p>
                    </div>
                </div>
            </div>

            <style>
                .modal-overlay {
                    display: none;
                    position: fixed;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: rgba(0, 0, 0, 0.6);
                    z-index: 2000;
                    justify-content: center;
                    align-items: center;
                    backdrop-filter: blur(5px);
                }

                .modal-content {
                    background: white;
                    width: 90%;
                    max-width: 400px;
                    padding: 2rem;
                    border-radius: 20px;
                    text-align: center;
                    position: relative;
                    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
                    animation: modalPop 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                }

                @keyframes modalPop {
                    from {
                        transform: scale(0.8);
                        opacity: 0;
                    }

                    to {
                        transform: scale(1);
                        opacity: 1;
                    }
                }

                .close-modal {
                    position: absolute;
                    top: 15px;
                    right: 20px;
                    font-size: 2rem;
                    color: #aaa;
                    cursor: pointer;
                    line-height: 1;
                }

                .close-modal:hover {
                    color: #333;
                }

                .modal-profile-img {
                    width: 120px;
                    height: 120px;
                    border-radius: 20px;
                    background-size: cover;
                    background-position: center;
                    margin: 0 auto 1.5rem;
                    border: 4px solid white;
                    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.15);
                }

                .modal-profile-name {
                    color: #e53e3e;
                    font-size: 1.5rem;
                    margin-bottom: 0.5rem;
                }

                .modal-profile-details {
                    color: #666;
                    margin-bottom: 2rem;
                    font-size: 1rem;
                }

                .modal-cta-box {
                    background: #fff5f5;
                    padding: 1.5rem;
                    border-radius: 15px;
                }

                .modal-cta-text {
                    color: #333;
                    font-weight: 500;
                    margin-bottom: 1.5rem;
                    line-height: 1.5;
                }

                .modal-header-decoration {
                    position: absolute;
                    top: -20px;
                    left: 50%;
                    transform: translateX(-50%);
                    font-size: 3rem;
                    color: #e53e3e;
                    text-shadow: 0 5px 10px rgba(229, 62, 62, 0.2);
                    animation: floatHeart 3s ease-in-out infinite;
                }

                @keyframes floatHeart {

                    0%,
                    100% {
                        transform: translateX(-50%) translateY(0);
                    }

                    50% {
                        transform: translateX(-50%) translateY(-10px);
                    }
                }

                .lumi-card {
                    cursor: pointer;
                    transition: transform 0.3s ease;
                }

                .lumi-card:hover {
                    transform: translateY(-5px);
                }
            </style>

            <script>
                let slides = document.querySelectorAll('.slide');
                let currentSlide = 0;
                setInterval(() => {
                    slides[currentSlide].classList.remove('active');
                    currentSlide = (currentSlide + 1) % slides.length;
                    slides[currentSlide].classList.add('active');
                }, 5000);

                // FAQ Accordion Script
                document.querySelectorAll('.faq-question').forEach(question => {
                    question.addEventListener('click', () => {
                        const item = question.parentElement;
                        const isActive = item.classList.contains('active');

                        // Close all other FAQ items
                        document.querySelectorAll('.faq-item').forEach(i => i.classList.remove('active'));

                        // Toggle current item
                        if (!isActive) {
                            item.classList.add('active');
                        }
                    });
                });

                // Featured Profile Modal Logic
                const modal = document.getElementById('loginGateModal');
                const closeModal = document.querySelector('.close-modal');
                const modalImg = document.getElementById('modalProfileImg');
                const modalName = document.getElementById('modalProfileName');
                const modalDetails = document.getElementById('modalProfileDetails');

                document.querySelectorAll('.lumi-card').forEach(card => {
                    card.addEventListener('click', () => {
                        // Extract info from the clicked card
                        const bgImage = card.querySelector('.lumi-card-img').style.backgroundImage;
                        const name = card.querySelector('h4').textContent;
                        const details = Array.from(card.querySelectorAll('p')).map(p => p.textContent).join(' | ');

                        // Populate modal
                        modalImg.style.backgroundImage = bgImage;
                        // Details removed as per user request to show only photos
                        if (modalName) modalName.textContent = "Profile Preview";
                        if (modalDetails) modalDetails.textContent = "Log in to view full bio and compatibility";

                        // Show modal
                        modal.style.display = 'flex';
                    });
                });

                closeModal.addEventListener('click', () => {
                    modal.style.display = 'none';
                });

                // Close on outside click
                window.addEventListener('click', (e) => {
                    if (e.target === modal) {
                        modal.style.display = 'none';
                    }
                });
                // Heart Rain Logic
                function createHeart() {
                    const container = document.getElementById('heartRain');
                    if (!container) return;

                    const heart = document.createElement('div');
                    heart.classList.add('falling-heart');
                    heart.innerHTML = '❤';
                    heart.style.left = Math.random() * 100 + 'vw';
                    heart.style.animationDuration = Math.random() * 5 + 5 + 's';
                    heart.style.opacity = '1'; /* Forced 100% visibility for rain */
                    heart.style.fontSize = Math.random() * 20 + 10 + 'px';

                    container.appendChild(heart);

                    setTimeout(() => {
                        heart.remove();
                    }, 10000);
                }
                setInterval(createHeart, 400);
            </script>
        </body>

        </html>