<#import "../layout.ftlh" as layout>
<@layout.layout title="Company Dashboard">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Company Dashboard</h1>
        <#if error??>
            <p class="text-danger text-center mb-4">${error}</p>
        </#if>
        <#if RequestParameters.success??>
            <p class="text-success text-center mb-4">${RequestParameters.success}</p>
        </#if>

        <div class="card shadow-sm mb-5">
            <div class="card-body">
                <h2 class="mb-4">Upload Logo</h2>
                <form action="/company/upload-logo" method="post" enctype="multipart/form-data" class="d-grid gap-3">
                    <div>
                        <label for="logo" class="form-label">Company Logo</label>
                        <input type="file" id="logo" name="logo" accept="image/*" required class="form-input">
                    </div>
                    <button type="submit" class="btn btn-primary w-100 py-2">Upload Logo</button>
                </form>
            </div>
        </div>

        <div class="card shadow-sm mb-5">
            <div class="card-body">
                <h2 class="mb-4">Create New Flight</h2>
                <form action="/company/flight/create" method="post" class="d-grid gap-3">
                    <div>
                        <label for="flightNumber" class="form-label">Flight Number</label>
                        <input type="text" id="flightNumber" name="flightNumber" required class="form-input"
                               value="${(flightCreation.flightNumber)!''}">
                        <#if errors?? && errors.hasFieldErrors('flightNumber')>
                            <p class="text-danger small">${errors.getFieldError('flightNumber').defaultMessage}</p>
                        </#if>
                    </div>
                    <div>
                        <label for="departureCityId" class="form-label">Departure City</label>
                        <select id="departureCityId" name="departureCityId" required class="form-select">
                            <option value="">Select city</option>
                            <#list cities as city>
                                <option value="${city.id}" <#if flightCreation.departureCityId?? && flightCreation.departureCityId == city.id>selected</#if>>${city.name}</option>
                            </#list>
                        </select>
                        <#if errors?? && errors.hasFieldErrors('departureCityId')>
                            <p class="text-danger small">${errors.getFieldError('departureCityId').defaultMessage}</p>
                        </#if>
                    </div>
                    <div>
                        <label for="arrivalCityId" class="form-label">Arrival City</label>
                        <select id="arrivalCityId" name="arrivalCityId" required class="form-select">
                            <option value="">Select city</option>
                            <#list cities as city>
                                <option value="${city.id}" <#if flightCreation.arrivalCityId?? && flightCreation.arrivalCityId == city.id>selected</#if>>${city.name}</option>
                            </#list>
                        </select>
                        <#if errors?? && errors.hasFieldErrors('arrivalCityId')>
                            <p class="text-danger small">${errors.getFieldError('arrivalCityId').defaultMessage}</p>
                        </#if>
                    </div>
                    <div>
                        <label for="departureTime" class="form-label">Departure Time</label>
                        <input type="datetime-local" id="departureTime" name="departureTime" required class="form-input"
                               value="${(flightCreation.departureTime)!''}">
                        <#if errors?? && errors.hasFieldErrors('departureTime')>
                            <p class="text-danger small">${errors.getFieldError('departureTime').defaultMessage}</p>
                        </#if>
                    </div>
                    <div>
                        <label for="arrivalTime" class="form-label">Arrival Time</label>
                        <input type="datetime-local" id="arrivalTime" name="arrivalTime" required class="form-input"
                               value="${(flightCreation.arrivalTime)!''}">
                        <#if errors?? && errors.hasFieldErrors('arrivalTime')>
                            <p class="text-danger small">${errors.getFieldError('arrivalTime').defaultMessage}</p>
                        </#if>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 py-2">Create Flight</button>
                </form>
            </div>
        </div>

        <div class="card shadow-sm">
            <div class="card-body">
                <h2 class="mb-4">Your Flights</h2>
                <#if flights?? && flights?has_content>
                    <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>Flight Number</th>
                            <th>Route</th>
                            <th>Departure</th>
                            <th>Arrival</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <#list flights.content as flight>
                            <tr>
                                <td>${flight.flightNumber}</td>
                                <td>${flight.departureCity.name} → ${flight.arrivalCity.name}</td>
                                <td>${flight.departureTime}</td>
                                <td>${flight.arrivalTime}</td>
                                <td><a href="/company/flight/${flight.id}/tickets" class="btn btn-sm btn-outline-primary">View Tickets</a></td>
                            </tr>
                        </#list>
                        </tbody>
                    </table>
                    <#if flights.totalPages gt 1>
                        <nav>
                            <ul class="pagination justify-content-center">
                                <#list 1..flights.totalPages as p>
                                    <li class="page-item ${(flights.number == p-1)?then('active', '')}">
                                        <a class="page-link" href="/company?page=${p-1}">${p}</a>
                                    </li>
                                </#list>
                            </ul>
                        </nav>
                    </#if>
                <#else>
                    <p class="text-center">No flights found.</p>
                </#if>
                <div class="mt-4 text-center">
                    <a href="/company/bookings" class="btn btn-primary">View Bookings</a>
                </div>
            </div>
        </div>
    </div>
</@layout.layout>