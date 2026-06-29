<%
	String contextPath = request.getContextPath();
	String pageTitle = "Fine Dine Reservation | Login";
	String activePage = "login";
	String bodyClass = "page-login";
%>
<%@ include file="/includes/site-header.jspf" %>

<section class="auth-layout">
	<div class="auth-visual card">
		<img class="visual-card__image" src="https://images.unsplash.com/photo-1414235077428-338989a2e8c0?auto=format&fit=crop&w=1200&q=80" alt="Elegant restaurant table with wine and plated dishes">
		<div class="auth-visual__overlay">
			<p class="eyebrow">Member access</p>
			<h3>Welcome back to Fine Dine.</h3>
			<p>Sign in to continue a polished reservation flow with saved details and receipt access.</p>
			<ul class="detail-list">
				<li><strong>Faster booking</strong><span>Saved profile details</span></li>
				<li><strong>Receipt access</strong><span>Download after confirmation</span></li>
				<li><strong>Theme choice</strong><span>Light or dark mode</span></li>
			</ul>
		</div>
	</div>

	<div class="auth-card card">
		<p class="eyebrow">Login</p>
		<h1>Return to your booking profile.</h1>
		<p>Use the email you registered with to resume reservations and receipts.</p>

		<form class="form-grid" action="<%= contextPath %>/login" method="post">
			<div class="field">
				<label for="login-email">Email</label>
				<input id="login-email" type="email" name="email" placeholder="you@example.com" required>
			</div>

			<div class="field">
				<label for="login-password">Password</label>
				<input id="login-password" type="password" name="password" placeholder="Enter your password" required>
			</div>

			<div class="form-actions">
				<button class="button button--primary" type="submit">Login</button>
				<a class="button button--ghost" href="<%= contextPath %>/register.jsp">Create account</a>
			</div>
		</form>

		<p class="helper-text">New here? Register first to save your preferences and booking history.</p>
	</div>
</section>

<%@ include file="/includes/site-footer.jspf" %>