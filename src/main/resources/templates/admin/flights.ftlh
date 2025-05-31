<#import "../layout.ftlh" as layout>
<@layout.layout title="Company Flights">
    <div class="container py-4">
        <h1 class="text-center mb-4">Company Flights</h1>
        <p><strong>Total Bookings: </strong> ${bookingCount}</p>
        <div class="card shadow-sm">
            <div class="card-body">
                <h2 class="mb-4">Flights</h2>
                <#if flights?? && flights?has_content>
                    <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>Flight Number</th>
                            <th>Route</th>
                            <th>Departure</th>
                            <th>Arrival</th>
                        </tr>
                        </thead>
                        <tbody>
                        <#list flights.content as flight>
                            <tr>
                                <td>${flight.flightNumber}</td>
                                <td>${flight.departureCity.name} → ${flight.arrivalCity.name}</td>
                                <td>${flight.departureTime}</td>
                                <td>${flight.arrivalTime}</td>
                                    <a href="/admin/flight/bookings?flightId=${flight.id}" class="btn btn-sm btn-outline-primary">View</a>
                                </td>
                            </tr>
                        </#list>
                        </tbody>
                    </table>
                    <#if flights.totalPages gt 1>
                        <nav>
                            <ul class="pagination justify-content-center">
                                <#list 1..flights.totalPages as p>
                                    <li class="page-item ${(flights.number == p-1)?then('active', '')}">
                                        <a class="page-link" href="/admin/company/flights?companyId=${flights.content[0].company.id}&page=${p-1}">${p}</a>
                                    </li>
                                </#list>
                            </ul>
                        </nav>
                    </#if>
                <#else>
                    <p class="text-center">No flights found.</p>
                </#if>
            </div>
        </div>
    </div>
</@layout.layout>