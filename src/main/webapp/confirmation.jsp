<%
    String contextPath = request.getContextPath();
    String pageTitle = "Fine Dine Reservation | Booking Confirmed";
    String activePage = "reserve";
    String bodyClass = "page-confirmation";

    String name = (String) session.getAttribute("userName");
    Integer table = (Integer) session.getAttribute("table");
    String date = (String) session.getAttribute("date");
    String slot = (String) session.getAttribute("slot");
    String menu = (String) session.getAttribute("menu");
    String food = (String) session.getAttribute("food");
    String allergy = (String) session.getAttribute("allergy");
    String price = (String) session.getAttribute("price");

    int capacity = 0;
    if (table != null) {
        switch (table) {
            case 1: capacity = 2; break;
            case 2: capacity = 4; break;
            case 3: capacity = 6; break;
            case 4: capacity = 8; break;
            case 5: capacity = 10; break;
            case 6: capacity = 12; break;
            case 7: capacity = 2; break;
            case 8: capacity = 4; break;
            case 9: capacity = 6; break;
            default: capacity = 0; break;
        }
    }

    String summaryName = name != null ? name : "Guest";
    String tableLabel = table != null ? "Table " + table : "Not selected";
    String capacityLabel = capacity > 0 ? capacity + " seats" : "Unknown capacity";
    String dateLabel = date != null ? date : "Not available";
    String slotLabel = slot != null ? slot : "Not available";
    String menuLabel = menu != null ? menu : "Not available";
    String foodLabel = food != null ? food : "Not available";
    String allergyLabel = allergy != null && !allergy.trim().isEmpty() ? allergy : "No allergies noted";
    String priceLabel = price != null ? "₹ " + price : "₹ 0";
    boolean bookingMissing = table == null;
    String safeSummaryName = escapeHtml(summaryName);
    String safeTableLabel = escapeHtml(tableLabel);
    String safeCapacityLabel = escapeHtml(capacityLabel);
    String safeDateLabel = escapeHtml(dateLabel);
    String safeSlotLabel = escapeHtml(slotLabel);
    String safeMenuLabel = escapeHtml(menuLabel);
    String safeFoodLabel = escapeHtml(foodLabel);
    String safeAllergyLabel = escapeHtml(allergyLabel);
    String safePriceLabel = escapeHtml(priceLabel);
%>
<%@ include file="/includes/site-header.jspf" %>

<% if (bookingMissing) { %>
<div class="empty-state card">
    <p class="eyebrow">No booking found</p>
    <h1>You do not have a saved reservation yet.</h1>
    <p>Complete a booking first so we can show the confirmation screen and receipt.</p>
    <div class="cta-row">
        <a class="button button--primary" href="<%= contextPath %>/reserve.jsp">Start booking</a>
    </div>
</div>
<% } else { %>
<section class="confirmation-layout">
    <div class="summary-card card">
        <div class="summary-card__media">
            <img class="visual-card__image" src="https://images.unsplash.com/photo-1509401119880-4a5b5e6e4f9c?auto=format&fit=crop&w=1200&q=80" alt="Warm restaurant table with plated dishes and candles">
        </div>
        <div class="summary-card__body">
            <p class="eyebrow">Booking confirmed</p>
            <h1>Thanks, <%= safeSummaryName %>. Your table is locked in.</h1>
            <p>We have saved your reservation and are ready for service.</p>

            <ul class="summary-list">
                <li><strong>Table</strong><span><%= safeTableLabel %> (<%= safeCapacityLabel %>)</span></li>
                <li><strong>Date</strong><span><%= safeDateLabel %></span></li>
                <li><strong>Time</strong><span><%= safeSlotLabel %></span></li>
                <li><strong>Course</strong><span><%= safeMenuLabel %></span></li>
                <li><strong>Food</strong><span><%= safeFoodLabel %></span></li>
                <li><strong>Allergy</strong><span><%= safeAllergyLabel %></span></li>
            </ul>

            <div class="price-callout">
                <span>Total price</span>
                <strong><%= safePriceLabel %></strong>
            </div>
        </div>
    </div>

    <div class="confirmation-card card">
        <div class="ribbon">Receipt ready</div>
        <h1>What happens next</h1>
        <p>Download the PDF receipt or start a new booking when you are ready.</p>

        <div class="cta-row">
            <a class="button button--primary" href="<%= contextPath %>/receipt">Download receipt</a>
            <a class="button button--ghost" href="<%= contextPath %>/reserve.jsp">Book another table</a>
        </div>

        <div class="notice">Need to make a change? Submit a new reservation to replace the previous details.</div>
    </div>
</section>
<% } %>

<%@ include file="/includes/site-footer.jspf" %>