 
 /*------------------------------------------------------------------------
   File        : EmployeeResource
   Author(s)   : Ramesh Chand Rebari
   Created     : Wed Jul 29 13:38:41 AST 2026
   Purpose     : Create Fake sesssion for unit Test Cases
   Notes       : 
 ----------------------------------------------------------------------*/

USING Progress.Lang.*.
USING common.ISessionProvider.
USING common.UserContext.
USING common.Loggers.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS common.TestSessionContext IMPLEMENTS common.ISessionProvider: 
    
    DEFINE PUBLIC PROPERTY TestUser AS UserContext NO-UNDO 
    GET.
    SET.
    
    METHOD PUBLIC UserContext GetCurrentUser():
        
        RETURN TestUser.
        
        CATCH ErrSource AS Progress.Lang.Error :
            Loggers:errorLog("E106",ErrSource:GetMessage(1), PROGRAM-NAME(1)).        
        END CATCH.   
    END METHOD.      

END CLASS.