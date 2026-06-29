<%
	String contextPath = request.getContextPath();
	String pageTitle = "Fine Dine Reservation | Home";
	String activePage = "home";
	String bodyClass = "page-home";
	String userName = (String) session.getAttribute("userName");
	String welcomeLine = userName != null ? "Welcome back, " + userName + "." : "A refined dining booking experience.";
%>
<%@ include file="/includes/site-header.jspf" %>

<section class="hero">
	<div class="hero__content">
		<p class="eyebrow">Fine dining reservations</p>
		<h1>Reserve a table with a polished, restaurant-grade experience.</h1>
		<p class="lead"><%= escapeHtml(welcomeLine) %> Browse tasting menus, choose the right table size, and move through booking steps with a clean interface that feels premium from the first click.</p>
		<div class="hero__actions">
			<a class="button button--primary" href="<%= contextPath %>/reserve.jsp">Book a table</a>
			<a class="button button--ghost" href="<%= contextPath %>/register.jsp">Create account</a>
		</div>
		<div class="stats">
			<div>
				<strong>9</strong>
				<span>curated tables</span>
			</div>
			<div>
				<strong>4.9</strong>
				<span>guest satisfaction</span>
			</div>
			<div>
				<strong>8</strong>
				<span>seasonal courses</span>
			</div>
		</div>
	</div>
	<div class="hero__visual">
		<img class="hero__image" src="https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1200&q=80" alt="Elegant dining table with warm lighting and plated dishes">
		<div class="hero__float">
			<p class="eyebrow">Tonight's highlight</p>
			<h3>Chef's tasting menu</h3>
			<p>Seasonal plates, warm ambience, and a booking flow designed to match the dining room.</p>
			<div class="inline-actions">
				<a class="button button--secondary" href="<%= contextPath %>/reserve.jsp">Reserve now</a>
			</div>
		</div>
	</div>
</section>

<section class="section">
	<div class="section-heading">
		<p class="eyebrow">Signature moments</p>
		<h2>Premium visuals for the full dining journey.</h2>
		<p>Each section pairs food photography with the details guests care about most: the room, the menu, and the confirmation flow.</p>
	</div>
	<div class="photo-grid">
		<article class="photo-card">
			<img class="photo-card__image" src="https://images.unsplash.com/photo-1482049016685-41de0d9f0d60?auto=format&fit=crop&w=1000&q=80" alt="Chef preparing a tasting plate">
			<div class="photo-card__body">
				<h3>Plated with intention</h3>
				<p>Signature dishes that look as refined as they taste.</p>
			</div>
		</article>
		<article class="photo-card">
			<img class="photo-card__image" src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1000&q=80" alt="Dining room with a spread of fresh food">
			<div class="photo-card__body">
				<h3>Warm dining atmosphere</h3>
				<p>Soft light, rich textures, and a room that feels immediately inviting.</p>
			</div>
		</article>
		<article class="photo-card">
			<img class="photo-card__image" src="https://images.unsplash.com/photo-1497543761895-637d7d6ef7e8?auto=format&fit=crop&w=1000&q=80" alt="Elegant dessert course served on a dark plate">
			<div class="photo-card__body">
				<h3>A memorable finish</h3>
				<p>Finish the evening with a course that feels like a final flourish.</p>
			</div>
		</article>
	</div>
</section>

<section class="section">
	<div class="section-heading">
		<p class="eyebrow">Why guests return</p>
		<h2>Simple booking flow. Stronger visual identity.</h2>
		<p>The layout keeps the important actions obvious while the photos and cards make the experience feel more premium.</p>
	</div>
	<div class="feature-grid">
		<article class="feature-card">
			<div class="feature-card__icon">01</div>
			<h3>Curated menus</h3>
			<p>Choose from 5-, 7-, 9-, or 12-course experiences with clear pricing and presentation.</p>
			<ul>
				<li>Seasonal tasting options</li>
				<li>Veg and non-veg choices</li>
			</ul>
		</article>
		<article class="feature-card">
			<div class="feature-card__icon">02</div>
			<h3>Elegant reservations</h3>
			<p>Select table size, date, and time in a fast, responsive flow that works on desktop and mobile.</p>
			<ul>
				<li>Capacity-aware table selection</li>
				<li>Fast preview before confirmation</li>
			</ul>
		</article>
		<article class="feature-card">
			<div class="feature-card__icon">03</div>
			<h3>Dark and light themes</h3>
			<p>Guests can switch styles instantly using the theme toggle in the navigation bar.</p>
			<ul>
				<li>Saved preference in local storage</li>
				<li>Balanced contrast in both modes</li>
			</ul>
		</article>
	</div>
</section>

<%@ include file="/includes/site-footer.jspf" %>