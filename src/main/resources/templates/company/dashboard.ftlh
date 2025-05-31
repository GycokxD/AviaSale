<#import "../layout.ftlh" as layout>
<@layout.layout title="Company Dashboard">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Company Dashboard</h1>
        <#if error??>
            <div class="alert alert-danger text-center mb-4">${error}</div>
        </#if>
        <#if RequestParameters.success??>
            <div class="alert alert-success text-center mb-4">${RequestParameters.success}</div>
        </#if>

        <#if company??>
            <h2 class="mb-4">Welcome, ${company.name}</h2>

            <div class="card shadow-sm mb-5">
                <div class="card-body">
                    <h3 class="mb-4">Upload Logo</h3>
                    <form action="/company/upload-logo" method="post" enctype="multipart/form-data" class="d-grid gap-3">
                        <div>
                            <label for="logo" class="form-label">Company Logo</label>
                            <input type="file" id="logo" name="logo" accept="image/*" required class="form-control">
                        </div>
                        <button type="submit" class="btn btn-primary w-100 py-2">Upload Logo</button>
                    </form>
                </div>
            </div>

            <div class="card shadow-sm mb-5">
                <div class="card-body">
                    <h3 class="mb-4">Create New Flight</h3>
                    <form action="/company/flight/create" method="post" class="d-grid gap-3">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                        <div>
                            <label for="flightNumber" class="form-label">Flight Number</label>
                            <input type="text" id="flightNumber" name="flightNumber" required class="form-control"
                                   value="${(flightCreation.flightNumber)!''}">
                            <#if result?? && result.hasFieldErrors('flightNumber')>
                                <div class="text-danger small">${result.getFieldError('flightNumber').defaultMessage}</div>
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
                            <#if result?? && result.hasFieldErrors('departureCityId')>
                                <div class="text-danger small">${result.getFieldError('departureCityId').defaultMessage}</div>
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
                            <#if result?? && result.hasFieldErrors('arrivalCityId')>
                                <div class="text-danger small">${result.getFieldError('arrivalCityId').defaultMessage}</div>
                            </#if>
                        </div>
                        <div>
                            <label for="departureTime" class="form-label">Departure Time</label>
                            <input type="datetime-local" id="departureTime" name="departureTime" required class="form-control"
                                   value="${(flightCreation.departureTime)!''}">
                            <#if result?? && result.hasFieldErrors('departureTime')>
                                <div class="text-danger small">${result.getFieldError('departureTime').defaultMessage}</div>
                            </#if>
                        </div>
                        <div>
                            <label for="arrivalTime" class="form-label">Arrival Time</label>
                            <input type="datetime-local" id="arrivalTime" name="arrivalTime" required class="form-control"
                                   value="${(flightCreation.arrivalTime)!''}">
                            <#if result?? && result.hasFieldErrors('arrivalTime')>
                                <div class="text-danger small">${result.getFieldError('arrivalTime').defaultMessage}</div>
                            </#if>
                        </div>
                        <button type="submit" class="btn btn-primary w-100 py-2">Create Flight</button>
                    </form>
                </div>
            </div>

            <div class="card shadow-sm">
                <div class="card-body">
                    <h3 class="mb-4">Your Flights</h3>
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
                                    <td>
                                        <a href="/company/flight/${flight.id}/tickets" class="btn btn-sm btn-outline-primary">View Tickets</a>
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
                                            <a class="page-link" href="/company?page=${p-1}">${p}</a>
                                        </li>
                                    </#list>
                                </ul>
                            </nav>
                        </#if>
                    <#else>
                        <p class="text-center">No flights found. Create a new flight above.</p>
                    </#if>
                    <div class="mt-4 text-center">
                        <a href="/company/bookings" class="btn btn-primary">View Bookings</a>
                    </div>
                </div>
            </div>
        <#else>
            <div class="alert alert-warning text-center">
                <h4>Company Not Found</h4>
                <p>Your company profile is not set up. Please contact the administrator.</p>
                <a href="/logout" class="btn btn-secondary">Log Out</a>
            </div>
        </#if>
    </div>
    <script>
        document.querySelector('form[action="/company/flight/create"]').addEventListener('submit', function(e) {
            const departureCity = document.getElementById('departureCityId').value;
            const arrivalCity = document.getElementById('arrivalCityId').value;
            const departureTime = new Date(document.getElementById('departureTime').value);
            const arrivalTime = new Date(document.getElementById('arrivalTime').value);

            if (departureCity === arrivalCity) {
                e.preventDefault();
                alert('Departure and arrival cities must be different.');
            }
            if (departureTime >= arrivalTime) {
                e.preventDefault();
                alert('Arrival time must be after departure time.');
            }
        });
    </script>
</@layout.layout>