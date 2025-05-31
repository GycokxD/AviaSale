<#import "../layout.ftlh" as layout>
<@layout.layout title="Company Bookings">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Company Bookings</h1>
        <div class="card shadow-sm">
            <div class="card-body">
                <h2 class="mb-4">Bookings</h2>
                <#if bookings?? && bookings?has_content>
                    <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>Flight</th>
                            <th>User</th>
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
                                <td>${booking.getUser().name} ${booking.getUser().surname}</td>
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
                                        <a class="page-link" href="/company/bookings?page=${p-1}">${p}</a>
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