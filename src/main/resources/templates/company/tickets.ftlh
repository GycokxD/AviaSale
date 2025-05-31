<#import "../layout.ftlh" as layout>
<@layout.layout title="Flight Tickets">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Flight Tickets</h1>
        <div class="card shadow-sm">
            <div class="card-body">
                <h2 class="mb-4">Tickets</h2>
                <#if tickets?? && tickets?has_content>
                    <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>Seat</th>
                            <th>Class</th>
                            <th>Price</th>
                            <th>Availability</th>
                        </tr>
                        </thead>
                        <tbody>
                        <#list tickets.content as ticket>
                            <tr>
                                <td>${ticket.id}</td>
                                <td>${ticket.seatNumber}</td>
                                <td>${ticket.ticketClass.ticketClass}</td>
                                <td>$${ticket.price}</td>
                                <td>${ticket.isAvailable?then('Available', 'Booked')}</td>
                            </tr>
                        </#list>
                        </tbody>
                    </table>
                    <#if tickets.totalPages gt 1>
                        <nav>
                            <ul class="pagination justify-content-center">
                                <#list 1..tickets.totalPages as p>
                                    <li class="page-item ${(tickets.number == p-1)?then('active', '')}">
                                        <a class="page-link" href="/company/flight/${tickets.first().flight.id}/tickets?page=${p-1}">${p}</a>
                                    </li>
                                </#list>
                            </ul>
                        </nav>
                    </#if>
                <#else>
                    <p class="text-center">No tickets found.</p>
                </#if>
            </div>
        </div>
    </div>
</@layout.layout>