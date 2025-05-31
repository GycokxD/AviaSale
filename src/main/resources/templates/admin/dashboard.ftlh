<#import "../layout.ftlh" as layout>
<@layout.layout title="Admin Dashboard">
    <div class="container py-4">
        <h1 class="mb-4 text-center">Admin Portal</h1>
        <#if error??>
            <p class="text-danger text-center mb-4">${error}</p>
        </#if>
        <#if RequestParameters.success??>
            <p class="text-success text-muted mb-4">${RequestParameters.success}</p>
        </#if>

        <div class="card shadow-sm mb-5">
            <div class="card-body">
                <h2 class="mb-4">Create New Company</h2>
                <form action="/admin/company/create" method="post" class="d-grid gap-3">
                    <div>
                        <label for="name" class="form-label">Company Name</label>
                        <input type="text" id="name" name="name" required class="form-input">
                    </div>
                    <div>
                        <label for="email" class="form-label">Email</label>
                        <input type="email" id="email" name="email" required class="form-input">
                    </div>
                    <div>
                        <label for="password" class="form-label">Password</label>
                        <input type="password" id="password" name="password" required class="form-input">
                    </div>
                    <div>
                        <label for="phoneNumber" class="form-label">Phone Number</label>
                        <input type="text" id="phoneNumber" name="phoneNumber" required class="form-input" placeholder="+1234567890">
                    </div>
                    <button type="submit" class="btn btn-primary w-100 py-2">Create Company</button>
                </form>
            </div>
        </div>

        <div class="card shadow-sm">
            <div class="card-body">
                <h2 class="mb-4">Manage Companies</h2>
                <#if companies?? && companies?has_content>
                    <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <#list companies.content as company>
                            <tr>
                                <td>${company.id}</td>
                                <td>${company.name}</td>
                                <td>${company.getUser().email}</td>
                                <td>${company.getUser().isEnabled()?then('Active', 'Inactive')}</td>
                                <td>
                                    <form action="/admin/company/toggle" method="post" style="display:inline;">
                                        <input type="hidden" name="companyId" value="${company.id}">
                                        <input type="hidden" name="freeze" value="${company.getUser().isEnabled()?then('true', 'false')}">
                                        <button type="submit" class="btn btn-sm btn-${company.getUser().isEnabled()?then('danger', 'success')}">
                                            ${company.getUser().isEnabled()?then('Freeze', 'Unfreeze')}
                                        </button>
                                    </form>
                                    <a href="/admin/company/flights?companyId=${company.id}" class="btn btn-sm btn-primary">View Flights</a>
                                </td>
                            </tr>
                        </#list>
                        </tbody>
                    </table>
                    <#if companies.totalPages gt 1>
                        <nav>
                            <ul class="pagination justify-content-center">
                                <#list 1..companies.totalPages as p>
                                    <li class="page-item ${(companies.number == p-1)?then('active', '')}">
                                        <a class="page-link" href="/admin?page=${p-1}">${p}</a>
                                    </li>
                                </#list>
                            </ul>
                        </nav>
                    </#if>
                <#else>
                    <p class="text-center">No companies found.</p>
                </#if>
            </div>
        </div>
    </div>
</@layout.layout>