<%
	String contextPath = request.getContextPath();
	String pageTitle = "Fine Dine Reservation | Register";
	String activePage = "register";
	String bodyClass = "page-register";
%>
<%@ include file="/includes/site-header.jspf" %>

<section class="auth-layout">
	<div class="auth-visual card">
		<img class="visual-card__image" src="https://images.unsplash.com/photo-1414235077428-338989a2e8c0?auto=format&fit=crop&w=1200&q=80" alt="Elegant plated meal and dining room ambience">
		<div class="auth-visual__overlay">
			<p class="eyebrow">Create your profile</p>
			<h3>Join the dining experience.</h3>
			<p>Create an account to keep your booking history, theme preference, and reservation details in one place.</p>
			<ul class="detail-list">
				<li><strong>Quick sign-in</strong><span>Use your email every time</span></li>
				<li><strong>Saved bookings</strong><span>Track confirmations and receipts</span></li>
				<li><strong>Better dining flow</strong><span>Faster repeat reservations</span></li>
			</ul>
		</div>
	</div>

	<div class="auth-card card">
		<p class="eyebrow">Register</p>
		<h1>Create your reservation profile.</h1>
		<p>Set up your account once, then manage future bookings with less friction.</p>

		<form class="form-grid" action="<%= contextPath %>/register" method="post">
			<div class="field">
				<label for="register-name">Name</label>
				<input id="register-name" name="name" type="text" placeholder="Your name" required>
			</div>

			<div class="field">
				<label for="register-email">Email</label>
				<input id="register-email" name="email" type="email" placeholder="you@example.com" required>
			</div>

			<div class="field">
				<label for="register-password">Password</label>
				<input id="register-password" name="password" type="password" placeholder="Create a secure password" minlength="6" required>
			</div>

			<div class="form-actions">
				<button class="button button--primary" type="submit">Register</button>
				<a class="button button--ghost" href="<%= contextPath %>/login.jsp">Already have an account?</a>
			</div>
		</form>

		<p class="helper-text">By registering, you can save tables, review receipts, and switch themes from any page.</p>
	</div>
</section>

<%@ include file="/includes/site-footer.jspf" %>