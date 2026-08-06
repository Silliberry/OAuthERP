/******************************************************************************
 * File        : api.js
 * Project     : OAuth ERP
 * Purpose     : REST API Layer
 ******************************************************************************/

"use strict";

class AuthApi {

    /**********************************************************************
     * Login
     *********************************************************************/
    static async login(employeeId, password) {

        /*
            Sprint 3: Mock Authentication
            Sprint 5: Replace this with OAuth / Keycloak (Authorization Code flow).
                      This function will no longer take employeeId/password directly;
                      login will happen via redirect to the Identity Provider.
        */

        return {
            success: true,
            accessToken: "mock-jwt-token",
            employeeId: employeeId
        };

    }

}

class EmployeeApi {

    /**********************************************************************
     * Accessible Employees (own record, or all, depending on role)
     *********************************************************************/
    static async getAccessibleEmployees() {

        /*
            Sprint 3: Mock Employees
            Sprint 5: Replace with

            GET {API_BASE}/EmployeeResource
            Headers: Authorization: Bearer <access_token>

            Real response is an ARRAY (1 row for a plain employee,
            many rows for HR/Manager) -- matches EmployeeResource's
            tested DATASET output, not a single flat object.
        */

        return [
            {
                empNum: 101,
                firstName: "Ramesh",
                lastName: "Chand Rebari",
                department: "Human Resource",
                roles: ["ROLE_HR"]
            }
        ];

    }

}
