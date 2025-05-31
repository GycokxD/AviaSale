<#import "layout.ftlh" as layout>
<@layout.layout title="AviaSale - Book Flights">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Find Your Perfect Flight</h1>

        <!-- Форма поиска -->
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
                                            <small>${ticket.flight.duration}</small>
                                        </div>
                                        <div>
                                            <strong>${ticket.flight.arrivalTime}</strong>
                                            <div class="text-muted">${ticket.flight.arrivalCity.name}</div>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-4 text-end">
                                    <#if currentUser?? && currentUser.roles?map(role -> role.role)?seq_contains('USER')>
                                        <a href="/book/${ticket.id}" class="btn btn-primary w-100 py-2">
                                            <i class="bi bi-ticket me-2"></i>Book Now
                                        </a>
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
</@layout.layout>