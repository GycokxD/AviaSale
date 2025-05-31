<#import "../layout.ftlh" as layout>
<@layout.layout title="Flight Tickets">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Flight Tickets</h1>
        <#if error??>
            <div class="alert alert-danger text-center mb-4">${error}</div>
        </#if>
        <#if tickets?? && tickets?has_content>
            <div class="card shadow-sm">
                <div class="card-body">
                    <h3 class="mb-4">Tickets for Flight</h3>
                    <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>Seat Number</th>
                            <th>Class</th>
                            <th>Price</th>
                            <th>Status</th>
                            <th>Created Date</th>
                        </tr>
                        </thead>
                        <tbody>
                        <#list tickets.content as ticket>
                            <tr>
                                <td>${ticket.id}</td>
                                <td>${ticket.seatNumber}</td>
                                <td>${ticket.ticketClass.ticketClass}</td>
                                <td>$${ticket.price}</td>
                                <td>${ticket.available?then("Available", "Booked")}</td>
                                <td>${ticket.createdDate}</td>
                            </tr>
                        </#list>
                        </tbody>
                    </table>
                    <#if tickets.totalPages gt 1>
                        <nav>
                            <ul class="pagination justify-content-center">
                                <#list 1..tickets.totalPages as p>
                                    <li class="page-item ${(tickets.number == p-1)?then('active', '')}">
                                        <a class="page-link" href="/company/flight/${tickets.content[0].flight.id}/tickets?page=${p-1}">${p}</a>
                                    </li>
                                </#list>
                            </ul>
                        </nav>
                    </#if>
                </div>
            </div>
        <#else>
            <div class="alert alert-warning text-center">
                <h4>No Tickets Found</h4>
                <p>No tickets are available for this flight.</p>
                <a href="/company" class="btn btn-primary">Back to Dashboard</a>
            </div>
        </#if>
    </div>
</@layout.layout>