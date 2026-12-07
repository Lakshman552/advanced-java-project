
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>CourseHub | Course Registration</title>


<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/home-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      

</head>

<body>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="logo">Course<span>Hub.</span></div>

    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="#about">About</a>
        <a href="#courses">Courses</a>
        <a href="login.jsp" class="nav-login">Login</a>
        <a href="register.jsp" class="nav-register">Register</a>
    </div>
    
    
    
</nav>

<!-- HERO SECTION -->
<section class="hero">

    <div class="hero-content">

        <span class="tag">WELCOME TO COURSEHUB</span>

        <h1>
            Build Your Future<br>
            With <span>Quality Education</span>
        </h1>

        <p>
            Discover the right courses, develop your skills
            and take the next step towards your dream career.
            Start your learning journey with us today.
        </p>

        <div class="hero-buttons">
            <a href="register.jsp" class="primary-btn">
                Get Started →
            </a>

            <a href="login.jsp" class="secondary-btn">
                Student Login
            </a>
        </div>

        <div class="statistics">
            <div>
                <h2>10+</h2>
                <p>Courses</p>
            </div>

            <div>
                <h2>500+</h2>
                <p>Students</p>
            </div>

            <div>
                <h2>100%</h2>
                <p>Learning Focus</p>
            </div>
        </div>

    </div>

    <div class="hero-image">
        <div class="image-card">
            <div class="book-icon">🎓</div>
            <h2>Learn. Grow. Succeed.</h2>
            <p>Your journey towards a better future starts here.</p>

            <div class="learning-box">
                <span>📚</span>
                <div>
                    <h4>Explore Courses</h4>
                    <small>Find your learning path</small>
                </div>
            </div>

            <div class="learning-box">
                <span>👨‍🎓</span>
                <div>
                    <h4>Student Portal</h4>
                    <small>Manage your registrations</small>
                </div>
            </div>

        </div>
    </div>

</section>

<!-- FEATURES -->
<section class="features" id="about">

    <div class="section-heading">
        <span>WHY CHOOSE US</span>
        <h2>Everything You Need to Learn</h2>
        <p>A simple platform to manage your educational journey.</p>
    </div>

    <div class="feature-container">

        <div class="feature-card">
            <div class="feature-icon">📖</div>
            <h3>Quality Courses</h3>
            <p>Explore different courses and choose the right one for your career.</p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">📝</div>
            <h3>Easy Registration</h3>
            <p>Register online and enroll in your preferred courses easily.</p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">📊</div>
            <h3>Track Progress</h3>
            <p>View your registered courses and manage your student account.</p>
        </div>

    </div>

</section>

<!-- COURSE SECTION -->
<section class="course-section" id="courses">

    <div class="section-heading">
        <span>START LEARNING</span>
        <h2>Explore Our Platform</h2>
    </div>

    <div class="course-container">

        <div class="course-card">
            <h2>🎓</h2>
            <h3>Student Portal</h3>
            <p>Access your account and manage course registrations.</p>
            <a href="login.jsp">Student Login →</a>
        </div>

        <div class="course-card">
            <h2>📚</h2>
            <h3>New Registration</h3>
            <p>Create your student account and start learning.</p>
            <a href="register.jsp">Register Now →</a>
        </div>

        <div class="course-card">
            <h2>🛡️</h2>
            <h3>Admin Portal</h3>
            <p>Manage students, courses and registrations.</p>
           <a href="login.jsp">Admin Login →</a>
        </div>

    </div>

</section>

<!-- FOOTER -->
<footer class="footer">
    <h2>Course<span>Hub.</span></h2>
    <p>Empowering students through better learning opportunities.</p>
    <p>© 2026 Course Registration System. All Rights Reserved.</p>
</footer>

</body>
</html>
