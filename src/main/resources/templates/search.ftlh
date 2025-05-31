<#import "layout.ftlh" as layout>
<@layout.layout title="Search Results">
    <div class="container py-4">
        <h1 class="text-center mb-4">Available Tickets</h1>
        <#if tickets?? && tickets?has_content>
            <div class="row">
                <#list tickets.content as ticket>
                    <div class="col-md-4 mb-3">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">${ticket.flight.company.name}</h5>
                                <#if ticket.flight.company.logo??>
                                    <img src="/logos/${ticket.flight.company.logo}" alt="${ticket.flight.company.name} logo" style="max-width: 100px;">
                                </#if>
                                <p class="card-text">
                                    <strong>Route:</strong> ${ticket.flight.departureCity.name} → ${ticket.flight.arrivalCity.name}<br>
                                    <strong>Departure:</strong> ${ticket.flight.departureTime}<br>
                                    <strong>Arrival:</strong> ${ticket.flight.arrivalTime}<br>
                                    <strong>Price:</strong> $${ticket.price}<br>
                                    <strong>Class:</strong> ${ticket.ticketClass.ticketClass}
                                </p>
                                <a href="/book/ticket?ticketId=${ticket.id}" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#bookingModal">Book</a>
                            </div>
                        </div>
                    </div>
                </#list>
            </div>
            <#if tickets.totalPages gt 1>
                <nav>
                    <ul class="pagination justify-content-center">
                        <#list 1..tickets.totalPages as p>
                            <li class="page-item ${(tickets.number == p-1)?then('active', '')}">
                                <a class="page-link" href="/search?fromCity=${fromCity}&toCity=${toCity}&dateRange=${dateRange}&page=${p-1}">${p}</a>
                            </li>
                        </#list>
                    </ul>
                </nav>
            </#if>
        <#else>
            <p class="text-center">No tickets found.</p>
        </#if>
    </div>
</@layout.layout>