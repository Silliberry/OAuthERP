/******************************************************************************
 * File        : dashboard.js
 ******************************************************************************/

"use strict";

document.addEventListener("DOMContentLoaded", initializeDashboard);

async function initializeDashboard() {

    if (!requireLogin()) {
        return;
    }

    try {

        const employees = await EmployeeApi.getAccessibleEmployees();

        if (!employees || employees.length === 0) {
            showError("No employee data available.");
            return;
        }

        /*
            The logged-in user's own record: for a plain employee this is
            the only row returned; for HR/Manager it is (for now) simply
            the first row. Once the real token is decoded (Sprint 5),
            match on empNum from the token instead of assuming index 0.
        */
        const currentEmployee = employees[0];

        displayEmployee(currentEmployee);
        displayCards(employees, currentEmployee);
        registerEvents();

    }
    catch (error) {
        showError(error.message);
    }

}

function displayEmployee(employee) {

    document.getElementById("empName").innerText = "Welcome " + employee.firstName;
    document.getElementById("empNum").innerText = employee.empNum;
    document.getElementById("empFullName").innerText = employee.firstName + " " + employee.lastName;
    document.getElementById("deptName").innerText = employee.department;
    document.getElementById("empRole").innerText = employee.roles.join(", ");

}

function displayCards(employees, currentEmployee) {

    const isHrOrManager =
        currentEmployee.roles.includes("ROLE_HR") ||
        currentEmployee.roles.includes("ROLE_MANAGER");

    if (isHrOrManager) {
        document.getElementById("employeeCount").innerText = employees.length;
    }
    else {
        document.getElementById("employeeCount").innerText = "-";
    }

    /* Customers / Orders / Items are not wired to a real resource yet. */
    document.getElementById("customerCount").innerText = "-";
    document.getElementById("orderCount").innerText = "-";
    document.getElementById("itemCount").innerText = "-";

}

function registerEvents() {
    document.getElementById("btnLogout").addEventListener("click", logout);
}

function logout() {
    sessionStorage.clear();
    window.location.href = "index.html";
}
