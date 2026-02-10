<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Register - SoulNest Matrimony</title>
        <link rel="stylesheet" href="css/style.css">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <style>
            .reg-card {
                background: white;
                padding: 3rem;
                border-radius: 40px;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
                max-width: 900px;
                margin: 2rem auto;
            }

            .form-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 1.5rem;
            }

            @media (max-width: 768px) {
                .form-grid {
                    grid-template-columns: 1fr;
                }
            }

            .file-upload-wrapper {
                grid-column: span 2;
                background: #f8fafc;
                padding: 2rem;
                border-radius: 20px;
                border: 2px dashed #cbd5e1;
                text-align: center;
                margin-top: 1rem;
            }

            @media (max-width: 768px) {
                .file-upload-wrapper {
                    grid-column: span 1;
                }
            }
        </style>
    </head>

    <body style="background: linear-gradient(135deg, #fdfcfb 0%, #e2d1c3 100%); min-height: 100vh; padding: 2rem;">

        <div class="reg-card">
            <div style="text-align: right; margin-bottom: 1rem;">
                <a href="index.jsp"
                    style="color: #64748b; text-decoration: none; font-weight: 500; font-size: 0.9rem;">🏠 Home</a>
            </div>
            <div style="text-align: center; margin-bottom: 3rem;">
                <h1 style="font-size: 2.5rem; font-weight: 800; color: #1a1a1a;">soul<span>nest</span></h1>
                <p style="color: #64748b; font-size: 1.1rem;">Join thousands of people finding their soulmate today.</p>
            </div>

            <% if(request.getAttribute("error") !=null || request.getParameter("error") !=null) { String
                errorMsg=request.getAttribute("error") !=null ? (String)request.getAttribute("error") :
                request.getParameter("error"); %>
                <div
                    style="color: #e53e3e; background: #fff5f5; padding: 1.2rem; border-radius: 15px; margin-bottom: 2rem; text-align: center; border: 1px solid #feb2b2; font-weight: 600;">
                    ⚠️ <%= errorMsg %>
                </div>
                <% } %>

                    <form action="register" method="post" enctype="multipart/form-data">
                        <div class="form-grid">
                            <div class="form-group">
                                <label>Full Name</label>
                                <input type="text" name="fullName" required placeholder="Enter your full name">
                            </div>
                            <div class="form-group">
                                <label>I am a</label>
                                <select name="gender" required>
                                    <option value="Female">Bride (Female)</option>
                                    <option value="Male">Groom (Male)</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label>Phone Number</label>
                                <input type="tel" name="phoneNumber" required placeholder="Enter your phone number">
                            </div>
                            <div class="form-group">
                                <label>Date of Birth</label>
                                <input type="date" name="dob" required>
                            </div>
                            <div class="form-group">
                                <label>Religion</label>
                                <input type="text" name="religion" required placeholder="e.g. Hindu, Muslim, Christian">
                            </div>
                            <div class="form-group">
                                <label>Caste</label>
                                <input type="text" name="caste" required placeholder="Enter your caste">
                            </div>
                            <div class="form-group">
                                <label>Mother Tongue</label>
                                <input type="text" name="motherTongue" required
                                    placeholder="e.g. Kannada, Hindi, Tamil">
                            </div>
                            <div class="form-group">
                                <label>Education</label>
                                <input type="text" name="education" required placeholder="Highest degree">
                            </div>
                            <div class="form-group">
                                <label>Occupation</label>
                                <input type="text" name="occupation" required placeholder="Your profession">
                            </div>
                            <div class="form-group">
                                <label>City</label>
                                <input type="text" name="city" required placeholder="e.g. Bangalore">
                            </div>
                            <div class="form-group">
                                <label>State</label>
                                <input type="text" name="state" required placeholder="e.g. Karnataka">
                            </div>
                            <div class="form-group">
                                <label>Email ID</label>
                                <input type="email" name="email" required placeholder="your.name@example.com">
                            </div>
                            <div class="form-group">
                                <label>Password</label>
                                <input type="password" name="password" required placeholder="Min 6 characters">
                            </div>

                            <div class="file-upload-wrapper"
                                style="grid-column: span 2; background: #f8fafc; padding: 2rem; border-radius: 20px; border: 2px dashed #cbd5e1; text-align: center; margin-top: 1rem;">
                                <h4 style="margin-bottom: 0.5rem; color: #334155;">Upload Your Profile Photo</h4>
                                <p style="font-size: 0.85rem; color: #64748b; margin-bottom: 1rem;">This is the first
                                    thing people see!</p>
                                <input type="file" name="profilePhoto" accept="image/*" required
                                    style="border: none; background: transparent;">
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary"
                            style="width: 100%; padding: 1.5rem; margin-top: 2rem; border-radius: 20px; font-size: 1.1rem; font-weight: 700; background: #e53e3e; border: none;">
                            Create My Free Account 🚀
                        </button>
                    </form>

                    <p style="text-align: center; margin-top: 2rem; color: #64748b;">
                        Already have an account? <a href="login.jsp"
                            style="color: #e53e3e; font-weight: 600; text-decoration: none;">Log In here</a>
                    </p>
        </div>
    </body>

    </html>