/*------------------------------------------------------------------------
  File        : EmployeeService
  Author(s)   : Ramesh Chand Rebari
  Created     : Thu Jul 16 12:45:20 AST 2026
  Purpose     :
  Notes       :     
----------------------------------------------------------------------*/
USING Progress.Lang.*.
USING common.UserContext.
USING common.Loggers.
USING Progress.Lang.AppError.
USING common.ResponseLog.

BLOCK-LEVEL ON ERROR UNDO, THROW.
  
CLASS services.EmployeeService:

    {const\const.i}
    
    DEFINE PRIVATE VARIABLE hdsEmployee AS HANDLE NO-UNDO.
     
    METHOD PUBLIC VOID GetAccessibleEmployees (INPUT objUser AS UserContext, 
                                                INPUT hdsEmployee  AS HANDLE):
        
        DEFINE BUFFER bEmployee FOR Employee.
        
        DEFINE VARIABLE liEmpNum    AS INTEGER   NO-UNDO.
        DEFINE VARIABLE hTTEmployee AS HANDLE    NO-UNDO.
        DEFINE VARIABLE lcUserID    AS CHARACTER NO-UNDO.
        DEFINE VARIABLE lcRole      AS CHARACTER NO-UNDO.
        DEFINE VARIABLE llAllowed   AS LOGICAL   NO-UNDO.
        
        
        IF NOT VALID-HANDLE(hdsEmployee) THEN
            UNDO, THROW NEW AppError("Employee dataset handle is not valid.", 0).

        hTTEmployee = hdsEmployee:GET-BUFFER-HANDLE('ttEmployee').

        IF NOT VALID-HANDLE(hTTEmployee) THEN
            UNDO, THROW NEW AppError("Temp-table ttEmployee is not available in dataset.", 0).

       
        hdsEmployee:EMPTY-DATASET ().
        
        ASSIGN lcUserID = TRIM(objUser:UserId)
               lcRole   = TRIM(objUser:ROLES).
                
        IF lcUserID = "" OR lcUserID = ? THEN 
            UNDO, THROW NEW AppError("Provide a valid UserID.", 0).
        
        liEmpNum = INTEGER(lcUserID) NO-ERROR. 
        
        IF ERROR-STATUS:ERROR THEN 
            UNDO, THROW NEW AppError("UserId must be numeric", 0).
            
        FIND FIRST bEmployee NO-LOCK 
            WHERE  bEmployee.EmpNum = liEmpNum NO-ERROR.          
        IF NOT AVAILABLE bEmployee THEN 
        DO:
            Loggers:errorLog("E101",
                SUBSTITUTE("Entered employee &1 not available!", liEmpNum), 
                PROGRAM-NAME(1)).
            UNDO, THROW NEW AppError(SUBSTITUTE("Employee &1 not found", liEmpNum), 404).
        END.   
       
        llAllowed = (LOOKUP({&HR}, objUser:Roles) > 0)
                    OR (LOOKUP({&MANAGER}, objUser:Roles) > 0).
        
        ResponseLog:mLogMsg(PROGRAM-NAME(1),  
                            STRING(llAllowed) + ":" + 
                            STRING(liEmpNum)  + ":" +
                            lcRole            + ":" +
                            lcUserID          + ":" +
                            bEmployee.FirstName). 
        IF llAllowed THEN 
        DO:               
            FOR EACH bEmployee NO-LOCK:
                hTTEmployee:BUFFER-CREATE().
                hTTEmployee:BUFFER-COPY(BUFFER bEmployee:HANDLE).
            END.       
        END.    
        ELSE  
        DO:
            FIND CURRENT bEmployee NO-ERROR.
            IF AVAILABLE bEmployee THEN 
            DO: 
                hTTEmployee:BUFFER-CREATE().
                hTTEmployee:BUFFER-COPY(BUFFER bEmployee:HANDLE).
            END.
            ELSE 
            DO:
                Loggers:errorLog("E102", 
                    SUBSTITUTE("Employee not found : &1",liEmpNum ),
                    PROGRAM-NAME(1)).
            END.    
        END.
        
        IF ERROR-STATUS:ERROR THEN DO: 
            Loggers:errorLog("E103", 
                "ReadEmployee failed: " + 
                ERROR-STATUS:GET-MESSAGE(1) + ":" + lcUserID,
                PROGRAM-NAME(1)).
        END.
        
        CATCH oAppErr AS Progress.Lang.SysError:
            MESSAGE oAppErr:GetMessage(1)
                VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.
        END CATCH.
        
        CATCH err AS Progress.Lang.Error:
            Loggers:errorLog("E105", 
                "ReadEmployee failed: " + 
                err:GetMessage(1) + ":" + lcUserID,
                PROGRAM-NAME(1)).
            UNDO, THROW err.
        END CATCH.
         
    END METHOD.
    
/*
METHOD PROTECTED CreateCustomer JsonObject(INPUT-OUTPUT dsCustomerDetails):
                                            
END METHOD.
    
METHOD PROTECTED UpdateCustomer JsonObject(INPUT-OUTPUT dsCustomerDetails):
                                            
END METHOD.
    
METHOD PROTECTED DeletedCustomer JsonObject(INPUT-OUTPUT dsCustomerDetails):
                                            
END METHOD.
  */                                       
END CLASS.
