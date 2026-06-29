<%
	String contextPath = request.getContextPath();
	String pageTitle = "Fine Dine Reservation | Book a Table";
	String activePage = "reserve";
	String bodyClass = "page-reserve";
%>
<%@ include file="/includes/site-header.jspf" %>

<section class="booking-layout">
	<div class="booking-visual card">
		<img class="visual-card__image" src="https://images.unsplash.com/photo-1551218808-94e220e084d2?auto=format&fit=crop&w=1200&q=80" alt="Restaurant table with beautifully plated dishes and warm candlelight">
		<div class="booking-visual__overlay">
			<p class="eyebrow">Reservation flow</p>
			<h3>Select the table, timing, and tasting style.</h3>
			<p>Everything here is structured to feel like a modern restaurant booking page.</p>
			<ul class="detail-list">
				<li><strong>Tables 1-9</strong><span>Different seat sizes</span></li>
				<li><strong>Flexible timings</strong><span>Morning to late night</span></li>
				<li><strong>Course choices</strong><span>5 to 12 courses</span></li>
			</ul>
		</div>
	</div>

	<div class="booking-card card">
		<p class="eyebrow">Table booking</p>
		<h1>Design your tasting experience.</h1>
		<p>Choose the details for your visit, then preview the total before confirming.</p>

		<form class="form-grid form-grid--two" action="<%= contextPath %>/preview.jsp" method="post">
			<div class="field">
				<label for="booking-table">Table</label>
				<select id="booking-table" name="table" required>
					<option value="" disabled selected>Select a table</option>
					<option value="1">Table 1 (2 seats)</option>
					<option value="2">Table 2 (4 seats)</option>
					<option value="3">Table 3 (6 seats)</option>
					<option value="4">Table 4 (8 seats)</option>
					<option value="5">Table 5 (10 seats)</option>
					<option value="6">Table 6 (12 seats)</option>
					<option value="7">Table 7 (2 seats)</option>
					<option value="8">Table 8 (4 seats)</option>
					<option value="9">Table 9 (6 seats)</option>
				</select>
			</div>

			<div class="field">
				<label for="booking-date">Date</label>
				<input id="booking-date" type="date" name="date" required>
			</div>

			<div class="field">
				<label for="booking-slot">Time slot</label>
				<select id="booking-slot" name="slot" required>
					<option value="" disabled selected>Select a time slot</option>
					<option>7 AM - 9 AM</option>
					<option>9 AM - 11 AM</option>
					<option>11 AM - 1 PM</option>
					<option>1 PM - 3 PM</option>
					<option>3 PM - 5 PM</option>
					<option>5 PM - 7 PM</option>
					<option>7 PM - 9 PM</option>
					<option>9 PM - 11 PM</option>
					<option>11 PM - 1 AM</option>
				</select>
			</div>

			<div class="field">
				<label for="booking-menu">Course</label>
				<select id="booking-menu" name="menu" required>
					<option value="" disabled selected>Select a course</option>
					<option>5-course</option>
					<option>7-course</option>
					<option>9-course</option>
					<option>12-course</option>
				</select>
			</div>

			<div class="field">
				<label for="booking-food">Food type</label>
				<select id="booking-food" name="food" required>
					<option value="" disabled selected>Select a preference</option>
					<option>Veg</option>
					<option>Non-Veg</option>
				</select>
			</div>

			<div class="field field--full">
				<label for="booking-allergy">Allergy notes</label>
				<textarea id="booking-allergy" name="allergy" placeholder="Add allergies or tasting preferences"></textarea>
			</div>

			<div class="field field--full">
				<div class="notice">Your final price will be calculated on the next screen before you confirm the reservation.</div>
			</div>

			<div class="form-actions field--full">
				<button class="button button--primary" type="submit">Review booking</button>
			</div>
		</form>
	</div>
</section>

<%@ include file="/includes/site-footer.jspf" %>