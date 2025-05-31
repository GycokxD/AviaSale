<#import "../layout.ftlh" as layout>
<@layout.layout title="Login">
    <div class="bg-white p-4 rounded shadow mx-auto" style="max-width: 28rem;">
        <h2 class="text-center mb-4 fw-bold">Login to AviaSale</h2>
        <#if RequestParameters.success??>
            <p class="text-success text-center mb-4">${RequestParameters.success}</p>
        </#if>
        <#if RequestParameters.error??>
            <p class="text-danger text-center mb-4">${RequestParameters.error}</p>
        </#if>
        <#if errors??>
            <p class="text-danger text-center mb-4">Please correct the errors below</p>
        </#if>
        <form action="/login" method="post" class="d-grid gap-3">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <div>
                <label for="email" class="form-label">Email</label>
                <input type="email" id="email" name="username" required class="form-input"
                       value="${(login.email)!''}" placeholder="example@aviasale.com">
                <#if errors?? && errors.hasFieldErrors('email')>
                    <p class="text-danger small">${errors.getFieldError('email').defaultMessage}</p>
                </#if>
            </div>
            <div>
                <label for="password" class="form-label">Password</label>
                <input type="password" id="password" name="password" required class="form-input">
                <#if errors?? && errors.hasFieldErrors('password')>
                    <p class="text-danger small">${errors.getFieldError('password').defaultMessage}</p>
                </#if>
            </div>
            <button type="submit" class="btn btn-primary w-100 py-2">Log In</button>
        </form>
        <p class="text-center mt-4">
            Don't have an account? <a href="/register" class="text-primary text-decoration-none">Register</a>
        </p>
    </div>
</@layout.layout>