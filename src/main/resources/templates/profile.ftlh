<#import "layout.ftlh" as layout>
<@layout.layout title="Profile">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Your Profile</h1>
        <#if error??>
            <p class="text-danger text-center mb-4">${error}</p>
        </#if>
        <#if RequestParameters.success??>
            <p class="text-success text-center mb-4">${RequestParameters.success}</p>
        </#if>

        <div class="card shadow-sm mb-5">
            <div class="card-body">
                <h2 class="mb-4">Update Profile</h2>
                <form action="/profile/update" method="post" class="d-grid gap-3">
                    <div>
                        <label for="name" class="form-label">Name</label>
                        <input type="text" id="name" name="name" required class="form-input"
                               value="${profile.name}">
                        <#if errors?? && errors.hasFieldErrors('name')>
                            <p class="text-danger small">${errors.getFieldError('name').defaultMessage}</p>
                        </#if>
                    </div>
                    <div>
                        <label for="surname" class="form-label">Surname</label>
                        <input type="text" id="surname" name="surname" required class="form-input"
                               value="${profile.surname}">
                        <#if errors?? && errors.hasFieldErrors('surname')>
                            <p class="text-danger small">${errors.getFieldError('surname').defaultMessage}</p>
                        </#if>
                    </div>
                    <div>
                        <label for="email" class="form-label">Email</label>
                        <input type="email" id="email" name="email" required class="form-input"
                               value="${profile.email}">
                        <#if errors?? && errors.hasFieldErrors('email')>
                            <p class="text-danger small">${errors.getFieldError('email').defaultMessage}</p>
                        </#if>
                    </div>
                    <div>
                        <label for="phoneNumber" class="form-label">Phone Number</label>
                        <input type="text" id="phoneNumber" name="phoneNumber" required class="form-input"
                               value="${profile.phoneNumber}">
                        <#if errors?? && errors.hasFieldErrors('phoneNumber')>
                            <p class="text-danger small">${errors.getFieldError('phoneNumber').defaultMessage}</p>
                        </#if>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 py-2">Update Profile</button>
                </form>
            </div>
        </div>

        <div class="card shadow-sm">
            <div class="card-body">
                <h2 class="mb-4">Booking History</h2>
                <#if bookings?? && bookings?has_content>
                    <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>Flight</th>
                            <th>Seat</th>
                            <th>Price</th>
                            <th>Booking Time</th>
                            <th>Status</th>
                        </tr>
                        </thead>
                        <tbody>
                        <#list bookings.content as booking>
                            <tr>
                                <td>${booking.ticket.id}</td>
                                <td>${booking.ticket.flight.flightNumber} (${booking.ticket.flight.departureCity.name} → ${booking.ticket.flight.arrivalCity.name})</td>
                                <td>${booking.ticket.seatNumber}</td>
                                <td>$${booking.ticket.price}</td>
                                <td>${booking.bookingTime}</td>
                                <td>${booking.isConfirmed?then('Confirmed', 'Pending')}</td>
                            </tr>
                        </#list>
                        </tbody>
                    </table>
                    <#if bookings.totalPages gt 1>
                        <nav>
                            <ul class="pagination justify-content-center">
                                <#list 1..bookings.totalPages as p>
                                    <li class="page-item ${(bookings.number == p-1)?then('active', '')}">
                                        <a class="page-link" href="/profile?page=${p-1}">${p}</a>
                                    </li>
                                </#list>
                            </ul>
                        </nav>
                    </#if>
                <#else>
                    <p class="text-center">No bookings found.</p>
                </#if>
            </div>
        </div>
    </div>
</@layout.layout>