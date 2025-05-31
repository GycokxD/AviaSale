<#import "../layout.ftlh" as layout>
<@layout.layout title="Register">
    <div class="bg-white p-4 rounded shadow mx-auto" style="max-width: 28rem;">
        <h2 class="text-center mb-4 fw-bold">Register with AviaSale</h2>
        <#if error??>
            <p class="text-danger text-center mb-4">${error}</p>
        </#if>
        <#if result?? && result.hasErrors()>
            <p class="text-danger text-center mb-4">Please correct the errors below</p>
        </#if>
        <form action="/register" method="post" class="d-grid gap-3">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <div>
                <label for="name" class="form-label">Name</label>
                <input type="text" id="name" name="name" required class="form-input"
                       value="${(user.name)!''}">
                <#if result?? && result.hasFieldErrors('name')>
                    <p class="text-danger small">${result.getFieldError('name').defaultMessage}</p>
                </#if>
            </div>
            <div>
                <label for="surname" class="form-label">Surname</label>
                <input type="text" id="surname" name="surname" required class="form-input"
                       value="${(user.surname)!''}">
                <#if result?? && result.hasFieldErrors('surname')>
                    <p class="text-danger small">${result.getFieldError('surname').defaultMessage}</p>
                </#if>
            </div>
            <div>
                <label for="email" class="form-label">Email</label>
                <input type="email" id="email" name="email" required class="form-input"
                       value="${(user.email)!''}">
                <#if result?? && result.hasFieldErrors('email')>
                    <p class="text-danger small">${result.getFieldError('email').defaultMessage}</p>
                </#if>
            </div>
            <div>
                <label for="phoneNumber" class="form-label">Phone Number</label>
                <input type="text" id="phoneNumber" name="phoneNumber" required class="form-input"
                       placeholder="+996123456789" value="${(user.phoneNumber)!''}">
                <#if result?? && result.hasFieldErrors('phoneNumber')>
                    <p class="text-danger small">${result.getFieldError('phoneNumber').defaultMessage}</p>
                </#if>
            </div>
            <div>
                <label for="password" class="form-label">Password</label>
                <input type="password" id="password" name="password" required class="form-input">
                <#if result?? && result.hasFieldErrors('password')>
                    <p class="text-danger small">${result.getFieldError('password').defaultMessage}</p>
                </#if>
            </div>
            <div>
                <label for="confirmPassword" class="form-label">Confirm Password</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required class="form-input">
                <#if result?? && result.hasFieldErrors('confirmPassword')>
                    <p class="text-danger small">${result.getFieldError('confirmPassword').defaultMessage}</p>
                </#if>
            </div>
            <button type="submit" class="btn btn-primary w-100 py-2">Register</button>
        </form>
        <p class="text-center mt-4">
            Already have an account? <a href="/login" class="text-primary text-decoration-none">Log In</a>
        </p>
    </div>
</@layout.layout>