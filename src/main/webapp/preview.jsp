<%
    String contextPath = request.getContextPath();
    String pageTitle = "Fine Dine Reservation | Review Booking";
    String activePage = "reserve";
    String bodyClass = "page-preview";

    String table = request.getParameter("table");
    String date = request.getParameter("date");
    String slot = request.getParameter("slot");
    String menu = request.getParameter("menu");
    String food = request.getParameter("food");
    String allergy = request.getParameter("allergy");

    int price = 0;
    if ("5-course".equals(menu)) {
        price = 1000;
    } else if ("7-course".equals(menu)) {
        price = 1500;
    } else if ("9-course".equals(menu)) {
        price = 2000;
    } else if ("12-course".equals(menu)) {
        price = 3000;
    }

    if ("Non-Veg".equals(food)) {
        price += 500;
    }

    int capacity = 0;
    if (table != null && !table.isEmpty()) {
        try {
            int tableId = Integer.parseInt(table);
            switch (tableId) {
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
        } catch (NumberFormatException ignored) {
            capacity = 0;
        }
    }

    String tableLabel = table != null && !table.isEmpty() ? "Table " + table : "Not selected";
    String capacityLabel = capacity > 0 ? capacity + " seats" : "Select a table";
    String dateLabel = date != null && !date.isEmpty() ? date : "Not selected";
    String slotLabel = slot != null && !slot.isEmpty() ? slot : "Not selected";
    String menuLabel = menu != null && !menu.isEmpty() ? menu : "Not selected";
    String foodLabel = food != null && !food.isEmpty() ? food : "Not selected";
    String allergyLabel = allergy != null && !allergy.trim().isEmpty() ? allergy : "No allergies noted";
    String priceLabel = price > 0 ? "₹ " + price : "Select a course to calculate the price";
    String safeTableLabel = escapeHtml(tableLabel);
    String safeCapacityLabel = escapeHtml(capacityLabel);
    String safeDateLabel = escapeHtml(dateLabel);
    String safeSlotLabel = escapeHtml(slotLabel);
    String safeMenuLabel = escapeHtml(menuLabel);
    String safeFoodLabel = escapeHtml(foodLabel);
    String safeAllergyLabel = escapeHtml(allergyLabel);
%>
<%@ include file="/includes/site-header.jspf" %>

<%
    boolean bookingReady = table != null && !table.isEmpty() && date != null && !date.isEmpty() && slot != null && !slot.isEmpty() && menu != null && !menu.isEmpty() && food != null && !food.isEmpty();
%>

<% if (!bookingReady) { %>
<div class="empty-state card">
    <p class="eyebrow">Incomplete booking</p>
    <h1>Please complete the reservation form first.</h1>
    <p>Some details are missing, so the preview cannot be finalized yet.</p>
    <div class="cta-row">
        <a class="button button--primary" href="<%= contextPath %>/reserve.jsp">Back to booking</a>
    </div>
</div>
<% } else { %>
<section class="preview-layout">
    <div class="visual-card card">
        <img class="visual-card__image" src="https://images.unsplash.com/photo-1490645935967-10de6ba17061?auto=format&fit=crop&w=1200&q=80" alt="Chef presenting a plated tasting course">
        <div class="visual-card__body">
            <p class="eyebrow">Review step</p>
            <h3>Check the details before we lock the table.</h3>
            <p>We have calculated the price from the selected course and meal style.</p>
            <ul class="detail-list">
                <li><strong><%= safeTableLabel %></strong><span><%= safeCapacityLabel %></span></li>
                <li><strong><%= safeDateLabel %></strong><span><%= safeSlotLabel %></span></li>
                <li><strong><%= safeMenuLabel %></strong><span><%= safeFoodLabel %></span></li>
            </ul>
        </div>
    </div>

    <div class="preview-card card">
        <div class="section-heading">
            <p class="eyebrow">Confirm your booking</p>
            <h1>Everything looks ready to submit.</h1>
            <p>Review the summary below, then finalize the reservation.</p>
        </div>

        <ul class="summary-list">
            <li><strong>Table</strong><span><%= safeTableLabel %> (<%= safeCapacityLabel %>)</span></li>
            <li><strong>Date</strong><span><%= safeDateLabel %></span></li>
            <li><strong>Time</strong><span><%= safeSlotLabel %></span></li>
            <li><strong>Course</strong><span><%= safeMenuLabel %></span></li>
            <li><strong>Food</strong><span><%= safeFoodLabel %></span></li>
            <li><strong>Allergy</strong><span><%= safeAllergyLabel %></span></li>
        </ul>

        <div class="price-callout">
            <span>Total estimate</span>
            <strong><%= priceLabel %></strong>
        </div>

        <form action="<%= contextPath %>/reserve" method="post">
            <input type="hidden" name="table" value="<%= escapeHtml(table != null ? table : "") %>">
            <input type="hidden" name="date" value="<%= escapeHtml(date != null ? date : "") %>">
            <input type="hidden" name="slot" value="<%= escapeHtml(slot != null ? slot : "") %>">
            <input type="hidden" name="menu" value="<%= escapeHtml(menu != null ? menu : "") %>">
            <input type="hidden" name="food" value="<%= escapeHtml(food != null ? food : "") %>">
            <input type="hidden" name="allergy" value="<%= escapeHtml(allergy != null ? allergy : "") %>">
            <input type="hidden" name="price" value="<%= price %>">

            <div class="form-actions">
                <a class="button button--ghost" href="<%= contextPath %>/reserve.jsp">Edit details</a>
                <button class="button button--primary" type="submit">Final confirm booking</button>
            </div>
        </form>
    </div>
</section>
<% } %>

<%@ include file="/includes/site-footer.jspf" %>