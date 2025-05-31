<#import "../layout.ftlh" as layout>
<@layout.layout title="Company Bookings">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Company Bookings</h1>
        <#if error??>
            <div class="alert alert-danger text-center mb-4">${error}</div>
        </#if>
        <#if bookings?? && bookings?has_content>
            <div class="card shadow-sm">
                <div class="card-body">
                    <h3 class="mb-4">Bookings for Your Flights</h3>
                    <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>Booking ID</th>
                            <th>Flight Number</th>
                            <th>Ticket Seat</th>
                            <th>User Email</th>
                            <th>Status</th>
                        </tr>
                        </thead>
                        <tbody>
                        <#list bookings.content as booking>
                            <tr>
                                <td>${booking.id}</td>
                                <td>${booking.ticket.flight.flightNumber}</td>
                                <td>${booking.ticket.seatNumber}</td>
                                <td>${booking.user.email}</td>
                                <td>${booking.confirmed?then("Confirmed", "Pending")}</td>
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
                </div>
            </div>
        <#else>
            <div class="alert alert-warning text-center">
                <h4>No Bookings Found</h4>
                <p>No bookings are available for your flights.</p>
                <a href="/company" class="btn btn-primary">Back to Dashboard</a>
            </div>
        </#if>
    </div>
</@layout.layout>