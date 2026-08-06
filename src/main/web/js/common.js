/*------------------------------------------------------------------
    File        : common.js
    Purpose     : Common utility functions
    Version     : 1.1
------------------------------------------------------------------*/

"use strict";

/*------------------------------------------------------------
    Message Functions
------------------------------------------------------------*/

function showError(message) {
    alert("❌ " + message);
}

function showSuccess(message) {
    alert("✅ " + message);
}

function showWarning(message) {
    alert("⚠️ " + message);
}

/*------------------------------------------------------------
    Validation
------------------------------------------------------------*/

function isBlank(value) {
    return value === null || value === undefined || value.trim() === "";
}

/*------------------------------------------------------------
    Session Guard
------------------------------------------------------------*/

function requireLogin() {
    if (!sessionStorage.getItem("access_token")) {
        window.location.href = "index.html";
        return false;
    }
    return true;
}
