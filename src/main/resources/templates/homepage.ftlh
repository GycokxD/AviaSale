<#import "layout.ftlh" as layout>
<@layout.layout title="AviaSale - Book Flights">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Find Your Perfect Flight</h1>
        <div class="card shadow-sm mb-5">
            <div class="card-body">
                <form action="/" method="get">
                    <div class="row g-3">
                        <div class="col-md-3">
                            <label for="fromCityId" class="form-label">From</label>
                            <select class="form-select" id="fromCityId" name="fromCityId" required>
                                <option value="">Select city</option>
                                <#list cities as city>
                                    <option value="${city.id}"
                                            <#if criteria?? && criteria.fromCityId?? && criteria.fromCityId == city.id>selected</#if>>
                                        ${city.name}
                                    </option>
                                </#list>
                            </select>
                        </div>

                        <div class="col-md-3">
                            <label for="toCityId" class="form-label">To</label>
                            <select class="form-select" id="toCityId" name="toCityId" required>
                                <option value="">Select city</option>
                                <#list cities as city>
                                    <option value="${city.id}"
                                            <#if criteria?? && criteria.toCityId?? && criteria.toCityId == city.id>selected</#if>>
                                        ${city.name}
                                    </option>
                                </#list>
                            </select>
                        </div>

                        <div class="col-md-3">
                            <label for="departureDate" class="form-label">Departure Date</label>
                            <input type="date" class="form-control" id="departureDate" name="departureDate"
                                   min="${.now?string('yyyy-MM-dd')}"
                                   value="${(criteria.departureDate)!''}" required>
                        </div>

                        <div class="col-md-3">
                            <label for="returnDate" class="form-label">Return Date</label>
                            <input type="date" class="form-control" id="returnDate" name="returnDate"
                                   min="${.now?string('yyyy-MM-dd')}"
                                   value="${(criteria.returnDate)!''}" required>
                        </div>
                    </div>

                    <div class="row mt-4">
                        <div class="col-md-12 text-center">
                            <button type="submit" class="btn btn-primary px-5 py-2">
                                <i class="bi bi-search me-2"></i>Search Flights
                            </button>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <#if tickets?? && tickets?has_content>
            <div class="mt-5">
                <h2 class="mb-4">Available Flights</h2>

                <#list tickets.content as ticket>
                    <div class="card mb-4 shadow-sm">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col-md-1">
                                    <#if ticket.flight.company.logo??>
                                        <img src="${ticket.flight.company.logo}"
                                             alt="${ticket.flight.company.name}"
                                             class="img-fluid rounded">
                                    <#else>
                                        <div class="bg-light border rounded p-2 text-center">
                                            <i class="bi bi-airplane fs-4"></i>
                                        </div>
                                    </#if>
                                </div>

                                <div class="col-md-7">
                                    <div class="d-flex justify-content-between">
                                        <div>
                                            <h5 class="mb-0">${ticket.flight.departureCity.name} → ${ticket.flight.arrivalCity.name}</h5>
                                            <small class="text-muted">${ticket.flight.company.name}</small>
                                        </div>
                                        <div class="text-end">
                                            <h4 class="text-primary mb-0">$${ticket.price}</h4>
                                            <small class="text-success">${ticket.ticketClass.ticketClass}</small>
                                        </div>
                                    </div>

                                    <hr class="my-2">

                                    <div class="d-flex justify-content-between">
                                        <div>
                                            <strong>${ticket.flight.departureTime}</strong>
                                            <div class="text-muted">${ticket.flight.departureCity.name}</div>
                                        </div>
                                        <div class="text-center">
                                            <div class="text-muted">
                                                <i class="bi bi-arrow-right"></i>
                                            </div>
                                            <#if ticket.flight.duration??>
                                                ${ticket.flight.duration.toHours()}h ${ticket.flight.duration.toMinutesPart()}m
                                            <#else>
                                                -
                                            </#if>
                                        </div>
                                        <div>
                                            <strong>${ticket.flight.arrivalTime}</strong>
                                            <div class="text-muted">${ticket.flight.arrivalCity.name}</div>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-4 text-end">
                                    <#if currentUser?? && currentUser.roles?map(role -> role.role)?seq_contains('USER')>
                                        <button class="btn btn-primary w-100 py-2 book-flight-btn"
                                                data-ticket-id="${ticket.id}"
                                                data-flight-number="${ticket.flight.flightNumber}"
                                                data-departure-city="${ticket.flight.departureCity.name}"
                                                data-arrival-city="${ticket.flight.arrivalCity.name}"
                                                data-departure-time="${ticket.flight.departureTime}"
                                                data-arrival-time="${ticket.flight.arrivalTime}"
                                                data-duration="<#if ticket.flight.duration??>${ticket.flight.duration.toHours()}h ${ticket.flight.duration.toMinutesPart()}m<#else>-</#if>"
                                                data-price="${ticket.price}"
                                                data-class="${ticket.ticketClass.ticketClass}"
                                                data-seat-number="${ticket.seatNumber}">
                                            <i class="bi bi-ticket me-2"></i>Book Now
                                        </button>
                                    <#else>
                                        <a href="/login" class="btn btn-outline-primary w-100 py-2">
                                            <i class="bi bi-box-arrow-in-right me-2"></i>Login to Book
                                        </a>
                                    </#if>
                                </div>
                            </div>
                        </div>
                    </div>
                </#list>

                <#if tickets.totalPages gt 1>
                    <nav class="mt-4">
                        <ul class="pagination justify-content-center">
                            <#list 1..tickets.totalPages as p>
                                <li class="page-item ${(tickets.number == p-1)?then('active', '')}">
                                    <a class="page-link"
                                       href="/?fromCityId=${criteria.fromCityId!}&toCityId=${criteria.toCityId!}&departureDate=${criteria.departureDate!}&returnDate=${criteria.returnDate!}&page=${p-1}">
                                        ${p}
                                    </a>
                                </li>
                            </#list>
                        </ul>
                    </nav>
                </#if>
            </div>

        <#elseif criteria?? && criteria.fromCityId??>
            <div class="alert alert-info text-center mt-5">
                <i class="bi bi-info-circle fs-4"></i>
                <h4 class="mt-2">No flights found</h4>
                <p>Try adjusting your search criteria</p>
            </div>
        </#if>
    </div>

    <div id="bookingModal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1050;">
        <div style="position: relative; margin: 5% auto; width: 90%; max-width: 500px; background: white; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.2);">
            <div style="padding: 20px; border-bottom: 1px solid #dee2e6;">
                <h5 style="margin: 0;">Book Ticket</h5>
                <button id="closeModalBtn" style="position: absolute; top: 15px; right: 15px; background: none; border: none; font-size: 1.5rem; cursor: pointer;">&times;</button>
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