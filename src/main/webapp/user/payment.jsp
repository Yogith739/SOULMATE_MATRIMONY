<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.soulnest.model.User, com.soulnest.model.Profile, com.soulnest.dao.ProfileDAO" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"USER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } String plan=request.getParameter("plan"); String
            priceStr=request.getParameter("price"); String monthsStr=request.getParameter("months"); if (plan==null ||
            priceStr==null || monthsStr==null) { response.sendRedirect("plans.jsp"); return; } double
            price=Double.parseDouble(priceStr); int months=Integer.parseInt(monthsStr); ProfileDAO profileDAO=new
            ProfileDAO(); Profile profile=profileDAO.getProfileByUserId(user.getUserId()); %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Payment - SoulNest</title>
                <link rel="stylesheet" href="../css/style.css?v=3.0">
                <link
                    href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Great+Vibes&family=Montserrat:wght@400;700;800&display=swap"
                    rel="stylesheet">
                <style>
                    .payment-container {
                        max-width: 1200px;
                        margin: 2rem auto;
                        padding: 2rem;
                        display: grid;
                        grid-template-columns: 1fr 400px;
                        gap: 2rem;
                    }

                    .payment-methods {
                        background: white;
                        border-radius: 20px;
                        padding: 2rem;
                        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                    }

                    .order-summary {
                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                        border-radius: 20px;
                        padding: 2rem;
                        color: white;
                        height: fit-content;
                        position: sticky;
                        top: 2rem;
                    }

                    .payment-method-option {
                        border: 2px solid #e0e0e0;
                        border-radius: 15px;
                        padding: 1.5rem;
                        margin-bottom: 1rem;
                        cursor: pointer;
                        transition: all 0.3s ease;
                        display: flex;
                        align-items: center;
                        gap: 1rem;
                    }

                    .payment-method-option:hover {
                        border-color: var(--secondary);
                        background: #fff5f5;
                        transform: translateX(5px);
                    }

                    .payment-method-option.active {
                        border-color: var(--secondary);
                        background: #fff5f5;
                        border-width: 3px;
                    }

                    .payment-method-icon {
                        width: 50px;
                        height: 50px;
                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                        border-radius: 12px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 1.5rem;
                    }

                    .payment-method-details h3 {
                        margin: 0;
                        font-size: 1.1rem;
                        color: #1a1a1a;
                    }

                    .payment-method-details p {
                        margin: 0.3rem 0 0 0;
                        font-size: 0.85rem;
                        color: #666;
                    }

                    .payment-form {
                        display: none;
                        margin-top: 1.5rem;
                        padding: 1.5rem;
                        background: #f9f9f9;
                        border-radius: 12px;
                    }

                    .payment-form.active {
                        display: block;
                        animation: slideDown 0.3s ease;
                    }

                    @keyframes slideDown {
                        from {
                            opacity: 0;
                            transform: translateY(-10px);
                        }

                        to {
                            opacity: 1;
                            transform: translateY(0);
                        }
                    }

                    .form-group {
                        margin-bottom: 1.2rem;
                    }

                    .form-group label {
                        display: block;
                        margin-bottom: 0.5rem;
                        font-weight: 600;
                        color: #333;
                        font-size: 0.9rem;
                    }

                    .form-group input,
                    .form-group select {
                        width: 100%;
                        padding: 0.8rem;
                        border: 2px solid #e0e0e0;
                        border-radius: 8px;
                        font-size: 0.95rem;
                        transition: border-color 0.3s;
                    }

                    .form-group input:focus,
                    .form-group select:focus {
                        outline: none;
                        border-color: var(--secondary);
                    }

                    .card-row {
                        display: grid;
                        grid-template-columns: 2fr 1fr;
                        gap: 1rem;
                    }

                    .summary-item {
                        display: flex;
                        justify-content: space-between;
                        margin-bottom: 1rem;
                        padding-bottom: 1rem;
                        border-bottom: 1px solid rgba(255, 255, 255, 0.2);
                    }

                    .summary-total {
                        display: flex;
                        justify-content: space-between;
                        font-size: 1.5rem;
                        font-weight: 700;
                        margin-top: 1rem;
                        padding-top: 1rem;
                        border-top: 2px solid rgba(255, 255, 255, 0.3);
                    }

                    .plan-badge {
                        display: inline-block;
                        background: rgba(255, 255, 255, 0.2);
                        padding: 0.3rem 1rem;
                        border-radius: 20px;
                        font-size: 0.85rem;
                        margin-bottom: 1rem;
                    }

                    .security-badge {
                        display: flex;
                        align-items: center;
                        gap: 0.5rem;
                        margin-top: 1.5rem;
                        padding: 1rem;
                        background: rgba(255, 255, 255, 0.1);
                        border-radius: 10px;
                        font-size: 0.85rem;
                    }

                    .pay-button {
                        width: 100%;
                        padding: 1rem;
                        background: linear-gradient(135deg, #e53e3e 0%, #c53030 100%);
                        color: white;
                        border: none;
                        border-radius: 12px;
                        font-size: 1.1rem;
                        font-weight: 700;
                        cursor: pointer;
                        transition: all 0.3s ease;
                        margin-top: 1.5rem;
                    }

                    .pay-button:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 10px 25px rgba(229, 62, 62, 0.3);
                    }

                    .pay-button:disabled {
                        background: #ccc;
                        cursor: not-allowed;
                        transform: none;
                    }

                    .upi-options {
                        display: grid;
                        grid-template-columns: repeat(4, 1fr);
                        gap: 1rem;
                        margin-top: 1rem;
                    }

                    .upi-app {
                        text-align: center;
                        padding: 1rem;
                        border: 2px solid #e0e0e0;
                        border-radius: 10px;
                        cursor: pointer;
                        transition: all 0.3s;
                    }

                    .upi-app:hover {
                        border-color: var(--secondary);
                        background: #fff5f5;
                    }

                    .upi-app.selected {
                        border-color: var(--secondary);
                        background: #fff5f5;
                        border-width: 3px;
                    }

                    .upi-icon {
                        font-size: 2rem;
                        margin-bottom: 0.5rem;
                    }

                    .upi-name {
                        font-size: 0.8rem;
                        font-weight: 600;
                    }

                    h2 {
                        color: #1a1a1a;
                        margin-bottom: 1.5rem;
                        font-size: 1.8rem;
                    }

                    .order-summary h2 {
                        color: white;
                    }
                </style>
            </head>

            <body class="dashboard-body">
                <div class="heart-rain" id="heartRain"></div>

                <nav>
                    <div class="logo">soul<span>nest</span></div>
                    <ul>
                        <li><a href="../index.jsp">Home</a></li>
                        <li><a href="dashboard.jsp">Dashboard</a></li>
                        <li><a href="search.jsp">Search</a></li>
                        <li><a href="interests.jsp">Messages & Interests</a></li>
                        <li><a href="plans.jsp" class="active">Membership</a></li>
                    </ul>
                    <div class="auth-buttons">
                        <a href="../logout" class="btn btn-primary" style="background:#e53e3e; border:none;">Logout</a>
                    </div>
                </nav>

                <div class="payment-container">
                    <div class="payment-methods">
                        <h2>💳 Choose Payment Method</h2>

                        <div class="payment-method-option" onclick="selectPaymentMethod('upi')">
                            <div class="payment-method-icon">📱</div>
                            <div class="payment-method-details">
                                <h3>UPI</h3>
                                <p>Pay using Google Pay, PhonePe, Paytm & more</p>
                            </div>
                        </div>
                        <div class="payment-form" id="upi-form">
                            <div class="upi-options">
                                <div class="upi-app" onclick="selectUPI('gpay')">
                                    <div class="upi-icon">🔵</div>
                                    <div class="upi-name">Google Pay</div>
                                </div>
                                <div class="upi-app" onclick="selectUPI('phonepe')">
                                    <div class="upi-icon">🟣</div>
                                    <div class="upi-name">PhonePe</div>
                                </div>
                                <div class="upi-app" onclick="selectUPI('paytm')">
                                    <div class="upi-icon">🔵</div>
                                    <div class="upi-name">Paytm</div>
                                </div>
                                <div class="upi-app" onclick="selectUPI('bhim')">
                                    <div class="upi-icon">🟢</div>
                                    <div class="upi-name">BHIM</div>
                                </div>
                            </div>
                            <div class="form-group" style="margin-top: 1.5rem;">
                                <label>Or Enter UPI ID</label>
                                <input type="text" id="upi-id" placeholder="yourname@upi"
                                    pattern="[a-zA-Z0-9.\-_]{2,256}@[a-zA-Z]{2,64}">
                            </div>
                            <input type="hidden" id="selected-upi" value="">
                        </div>

                        <div class="payment-method-option" onclick="selectPaymentMethod('card')">
                            <div class="payment-method-icon">💳</div>
                            <div class="payment-method-details">
                                <h3>Credit / Debit Card</h3>
                                <p>Visa, Mastercard, RuPay & more</p>
                            </div>
                        </div>
                        <div class="payment-form" id="card-form">
                            <div class="form-group">
                                <label>Card Number</label>
                                <input type="text" id="card-number" placeholder="1234 5678 9012 3456" maxlength="19"
                                    pattern="[0-9 ]{13,19}">
                            </div>
                            <div class="form-group">
                                <label>Cardholder Name</label>
                                <input type="text" id="card-name" placeholder="Name on card">
                            </div>
                            <div class="card-row">
                                <div class="form-group">
                                    <label>Expiry Date</label>
                                    <input type="text" id="card-expiry" placeholder="MM/YY" maxlength="5"
                                        pattern="[0-9]{2}/[0-9]{2}">
                                </div>
                                <div class="form-group">
                                    <label>CVV</label>
                                    <input type="password" id="card-cvv" placeholder="123" maxlength="3"
                                        pattern="[0-9]{3}">
                                </div>
                            </div>
                        </div>

                        <div class="payment-method-option" onclick="selectPaymentMethod('netbanking')">
                            <div class="payment-method-icon">🏦</div>
                            <div class="payment-method-details">
                                <h3>Net Banking</h3>
                                <p>All major banks supported</p>
                            </div>
                        </div>
                        <div class="payment-form" id="netbanking-form">
                            <div class="form-group">
                                <label>Select Your Bank</label>
                                <select id="bank-select">
                                    <option value="">Choose your bank</option>
                                    <option value="sbi">State Bank of India</option>
                                    <option value="hdfc">HDFC Bank</option>
                                    <option value="icici">ICICI Bank</option>
                                    <option value="axis">Axis Bank</option>
                                    <option value="kotak">Kotak Mahindra Bank</option>
                                    <option value="pnb">Punjab National Bank</option>
                                    <option value="bob">Bank of Baroda</option>
                                    <option value="canara">Canara Bank</option>
                                </select>
                            </div>
                        </div>

                        <div class="payment-method-option" onclick="selectPaymentMethod('wallet')">
                            <div class="payment-method-icon">👛</div>
                            <div class="payment-method-details">
                                <h3>Wallets</h3>
                                <p>Paytm, PhonePe, Amazon Pay & more</p>
                            </div>
                        </div>
                        <div class="payment-form" id="wallet-form">
                            <div class="form-group">
                                <label>Select Wallet</label>
                                <select id="wallet-select">
                                    <option value="">Choose your wallet</option>
                                    <option value="paytm">Paytm Wallet</option>
                                    <option value="phonepe">PhonePe Wallet</option>
                                    <option value="amazonpay">Amazon Pay</option>
                                    <option value="mobikwik">Mobikwik</option>
                                    <option value="freecharge">Freecharge</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <div class="order-summary">
                        <h2>📋 Order Summary</h2>
                        <div class="plan-badge">
                            <%=plan%> Plan
                        </div>

                        <div class="summary-item">
                            <span>Plan Name</span>
                            <strong>
                                <%=plan%>
                            </strong>
                        </div>

                        <div class="summary-item">
                            <span>Duration</span>
                            <strong>
                                <%=months%> Month<%= months> 1 ? "s" : "" %>
                            </strong>
                        </div>

                        <div class="summary-item">
                            <span>Subtotal</span>
                            <strong>₹<%=String.format("%.2f", price)%></strong>
                        </div>

                        <div class="summary-item">
                            <span>GST (18%)</span>
                            <strong>₹<%=String.format("%.2f", price * 0.18)%></strong>
                        </div>

                        <div class="summary-total">
                            <span>Total Amount</span>
                            <strong>₹<%=String.format("%.2f", price * 1.18)%></strong>
                        </div>

                        <form id="payment-form" action="process-payment.jsp" method="POST">
                            <input type="hidden" name="plan" value="<%=plan%>">
                            <input type="hidden" name="price" value="<%=price%>">
                            <input type="hidden" name="months" value="<%=months%>">
                            <input type="hidden" name="payment-method" id="payment-method-input" value="">
                            <input type="hidden" name="payment-details" id="payment-details-input" value="">

                            <button type="submit" class="pay-button" id="pay-btn" disabled>
                                💰 Pay ₹<%=String.format("%.2f", price * 1.18)%>
                            </button>
                        </form>

                        <div class="security-badge">
                            <span>🔒</span>
                            <span>100% Secure Payment. Your data is encrypted.</span>
                        </div>
                    </div>
                </div>

                <script>
                    let selectedMethod = null;
                    let selectedUPIApp = null;

                    function selectPaymentMethod(method) {
                        document.querySelectorAll('.payment-form').forEach(form => {
                            form.classList.remove('active');
                        });

                        document.querySelectorAll('.payment-method-option').forEach(option => {
                            option.classList.remove('active');
                        });

                        const form = document.getElementById(method + '-form');
                        if (form) {
                            form.classList.add('active');
                        }

                        event.currentTarget.classList.add('active');
                        selectedMethod = method;

                        document.getElementById('payment-method-input').value = method;
                        document.getElementById('pay-btn').disabled = false;
                    }

                    function selectUPI(app) {
                        document.querySelectorAll('.upi-app').forEach(upiApp => {
                            upiApp.classList.remove('selected');
                        });
                        event.currentTarget.classList.add('selected');
                        selectedUPIApp = app;
                        document.getElementById('selected-upi').value = app;
                    }

                    document.getElementById('payment-form').addEventListener('submit', function (e) {
                        e.preventDefault();

                        let paymentDetails = {};

                        if (selectedMethod === 'upi') {
                            const upiId = document.getElementById('upi-id').value;
                            const selectedUPI = document.getElementById('selected-upi').value;

                            if (!upiId && !selectedUPI) {
                                alert('Please select a UPI app or enter UPI ID');
                                return;
                            }

                            paymentDetails = {
                                method: 'upi',
                                upiId: upiId,
                                app: selectedUPI
                            };
                        } else if (selectedMethod === 'card') {
                            const cardNumber = document.getElementById('card-number').value;
                            const cardName = document.getElementById('card-name').value;
                            const cardExpiry = document.getElementById('card-expiry').value;
                            const cardCVV = document.getElementById('card-cvv').value;

                            if (!cardNumber || !cardName || !cardExpiry || !cardCVV) {
                                alert('Please fill all card details');
                                return;
                            }

                            paymentDetails = {
                                method: 'card',
                                last4: cardNumber.slice(-4)
                            };
                        } else if (selectedMethod === 'netbanking') {
                            const bank = document.getElementById('bank-select').value;

                            if (!bank) {
                                alert('Please select a bank');
                                return;
                            }

                            paymentDetails = {
                                method: 'netbanking',
                                bank: bank
                            };
                        } else if (selectedMethod === 'wallet') {
                            const wallet = document.getElementById('wallet-select').value;

                            if (!wallet) {
                                alert('Please select a wallet');
                                return;
                            }

                            paymentDetails = {
                                method: 'wallet',
                                wallet: wallet
                            };
                        }

                        document.getElementById('payment-details-input').value = JSON.stringify(paymentDetails);

                        const payBtn = document.getElementById('pay-btn');
                        payBtn.innerHTML = '⏳ Processing...';
                        payBtn.disabled = true;

                        this.submit();
                    });

                    document.getElementById('card-number')?.addEventListener('input', function (e) {
                        let value = e.target.value.replace(/\s/g, '');
                        let formattedValue = value.match(/.{1,4}/g)?.join(' ') || value;
                        e.target.value = formattedValue;
                    });

                    document.getElementById('card-expiry')?.addEventListener('input', function (e) {
                        let value = e.target.value.replace(/\D/g, '');
                        if (value.length >= 2) {
                            value = value.slice(0, 2) + '/' + value.slice(2, 4);
                        }
                        e.target.value = value;
                    });

                    function createHeart() {
                        const container = document.getElementById('heartRain');
                        if (!container) return;
                        const heart = document.createElement('div');
                        heart.classList.add('falling-heart');
                        heart.innerHTML = '❤';
                        heart.style.left = Math.random() * 100 + 'vw';
                        heart.style.animationDuration = Math.random() * 5 + 5 + 's';
                        heart.style.opacity = '1';
                        heart.style.fontSize = Math.random() * 15 + 10 + 'px';
                        container.appendChild(heart);
                        setTimeout(() => heart.remove(), 10000);
                    }
                    setInterval(createHeart, 600);
                </script>
            </body>

            </html>