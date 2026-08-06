/******************************************************************************
 * File        : login.js
 ******************************************************************************/

"use strict";

document
    .getElementById("loginForm")
    .addEventListener("submit", login);

async function login(event) {

    event.preventDefault();

    const employeeId = document.getElementById("employeeId").value.trim();
    const password = document.getElementById("password").value.trim();

    if (isBlank(employeeId)) {
        showWarning("Employee ID is required.");
        return;
    }

    if (isBlank(password)) {
        showWarning("Password is required.");
        return;
    }

    try {

        const response = await AuthApi.login(employeeId, password);

        sessionStorage.setItem("access_token", response.accessToken);
        sessionStorage.setItem("employeeId", response.employeeId);

        window.location.href = "dashboard.html";

    }
    catch (error) {
        showError(error.message);
    }

}
