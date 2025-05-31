<#import "layout.ftlh" as layout>
<@layout.layout title="Available Tickets">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Available Tickets</h1>

        <#if tickets?? && tickets?has_content>
            <div class="mt-5">
                <h2 class="mb-4">Tickets for Flight ${tickets.content[0].flight.flightNumber}</h2>
                <p><strong>Route:</strong> ${tickets.content[0].flight.departureCity.name} → ${tickets.content[0].flight.arrivalCity.name}</p>
                <p><strong>Company:</strong> ${tickets.content[0].flight.company.name}</p>

                <#list tickets.content as ticket>
                    <#if ticket.isAvailable()>
                        <div class="card mb-4 shadow-sm">
                            <div class="card-body">
                                <div class="row align-items-center">
                                    <div class="col-md-8">
                                        <div class="d-flex justify-content-between">
                                            <div>
                                                <h5 class="mb-0">Ticket #${ticket.id}</h5>
                                                <small class="text-muted">Seat: ${ticket.seatNumber}</small>
                                            </div>
                                            <div class="text-end">
                                                <h4 class="text-primary mb-0">$${ticket.price}</h4>
                                                <small class="text-success">${ticket.ticketClass.ticketClass}</small>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-4 text-end">
                                            <button class="btn btn-primary w-100 py-2 book-flight-btn"
                                                    data-ticket-id="${ticket.id}"
                                                    data-flight-number="${ticket.flight.flightNumber}"
                                                    data-departure-city="${ticket.flight.departureCity.name}"
                                                    data-arrival-city="${ticket.flight.arrivalCity.name}"
                                                    data-departure-time="${ticket.flight.departureTime}"
                                                    data-arrival-time="${ticket.flight.arrivalTime}"
                                                    data-duration="<#if ticket.flight.getDuration()??>${ticket.flight.getDuration().toHours()}h ${ticket.flight.getDuration().toMinutesPart()}m<#else>-</#if>"
                                                    data-price="${ticket.price}"
                                                    data-class="${ticket.ticketClass.ticketClass}"
                                                    data-seat-number="${ticket.seatNumber}">
                                                <i class="bi bi-ticket me-2"></i>Book Now
                                            </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </#if>
                </#list>

                <#if tickets.totalPages gt 1>
                    <nav class="mt-4">
                        <ul class="pagination justify-content-center">
                            <#list 1..tickets.totalPages as p>
                                <li class="page-item ${(tickets.number == p-1)?then('active', '')}">
                                    <a class="page-link" href="/company/flight/${tickets.content[0].flight.id}/tickets?page=${p-1}">
                                        ${p}
                                    </a>
                                </li>
                            </#list>
                        </ul>
                    </nav>
                </#if>
            </div>

        <#else>
            <div class="alert alert-info text-center mt-5">
                <i class="bi bi-info-circle fs-4"></i>
                <h4 class="mt-2">No available tickets found</h4>
                <p>Try another flight or check back later.</p>
                <a href="/" class="btn btn-primary mt-2">Back to Search</a>
            </div>
        </#if>
    </div>

    <div id="bookingModal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1050;">
        <div style="position: relative; margin: 5% auto; width: 90%; max-width: 500px; background: white; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.2);">
            <div style="padding: 20px; border-bottom: 1px solid #dee2e6;">
                <h5 style="margin: 0;">Book Ticket</h5>
                <button id="closeModalBtn" style="position: absolute; top: 15px; right: 15px; background: none; border: none; font-size: 1.5rem; cursor: pointer;">×</button>
            </div>
            <div id="modalBody" style="padding: 20px;">
                <p><strong>Flight:</strong> <span id="modalFlightNumber"></span></p>
                <p><strong>Departure:</strong> <span id="modalDepartureTime"></span>, <span id="modalDepartureCity"></span></p>
                <p><strong>Arrival:</strong> <span id="modalArrivalTime"></span>, <span id="modalArrivalCity"></span></p>
                <p><strong>Duration:</strong> <span id="modalDuration"></span></p>
                <p><strong>Class:</strong> <span id="modalClass"></span></p>
                <p><strong>Seat:</strong> <span id="modalSeatNumber"></span></p>
                <p><strong>Price:</strong> $<span id="modalPrice"></span></p>
            </div>
            <div style="padding: 20px; border-top: 1px solid #dee2e6; display: flex; justify-content: flex-end;">
                <form id="confirmBookingForm" action="/book/confirm" method="post">
                    <input type="hidden" id="modalTicketId" name="ticketId">
                    <input type="hidden" id="modalSeatNumberInput" name="seatNumber">
                    <button type="submit" class="btn btn-primary">Confirm Booking</button>
                </form>
            </div>
        </div>
    </div>

    <script>
        function formatDateTime(dateTimeStr) {
            const date = new Date(dateTimeStr);
            return date.toLocaleString('en-US', {
                year: 'numeric',
                month: 'short',
                day: 'numeric',
                hour: '2-digit',
                minute: '2-digit'
            });
        }

        const bookButtons = document.querySelectorAll('.book-flight-btn');
        const modal = document.getElementById('bookingModal');
        const closeModalBtn = document.getElementById('closeModalBtn');

        bookButtons.forEach(button => {
            button.addEventListener('click', function() {
                const ticketId = this.getAttribute('data-ticket-id');
                const flightNumber = this.getAttribute('data-flight-number');
                const departureCity = this.getAttribute('data-departure-city');
                const arrivalCity = this.getAttribute('data-arrival-city');
                const departureTime = formatDateTime(this.getAttribute('data-departure-time'));
                const arrivalTime = formatDateTime(this.getAttribute('data-arrival-time'));
                const duration = this.getAttribute('data-duration');
                const price = this.getAttribute('data-price');
                const ticketClass = this.getAttribute('data-class');
                const seatNumber = this.getAttribute('data-seat-number');

                document.getElementById('modalFlightNumber').textContent = flightNumber;
                document.getElementById('modalDepartureCity').textContent = departureCity;
                document.getElementById('modalArrivalCity').textContent = arrivalCity;
                document.getElementById('modalDepartureTime').textContent = departureTime;
                document.getElementById('modalArrivalTime').textContent = arrivalTime;
                document.getElementById('modalDuration').textContent = duration;
                document.getElementById('modalPrice').textContent = price;
                document.getElementById('modalClass').textContent = ticketClass;
                document.getElementById('modalSeatNumber').textContent = seatNumber;

                document.getElementById('modalTicketId').value = ticketId;
                document.getElementById('modalSeatNumberInput').value = seatNumber;

                modal.style.display = 'block';
            });
        });

        closeModalBtn.addEventListener('click', function() {
            modal.style.display = 'none';
        });

        window.addEventListener('click', function(event) {
            if (event.target === modal) {
                modal.style.display = 'none';
            }
        });
    </script>
</@layout.layout>