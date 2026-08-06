
/*------------------------------------------------------------------------
   File        : SessionContext
   Author(s)   : Ramesh Chand Rebari
   Created     : Tue Jul 21 14:16:43 AST 2026
   Purpose     : Session informations
   Notes       : v1 - 2026
 ----------------------------------------------------------------------*/
 
USING Progress.Lang.*.
USING common.UserContext.
USING common.ISessionProvider.
USING common.Loggers.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS common.SessionContext IMPLEMENTS ISessionProvider : 

    METHOD PUBLIC UserContext GetCurrentUser():
        
        DEFINE VARIABLE objUser AS UserContext NO-UNDO.
        DEFINE VARIABLE lhCP    AS HANDLE      NO-UNDO.
         
        lhCP = SESSION:CURRENT-REQUEST-INFO:GETCLIENTPRINCIPAL().
         
        IF NOT VALID-HANDLE(lhCP) THEN
            UNDO, THROW NEW Progress.Lang.AppError("No valid session/token present", 401).

        objUser = NEW UserContext().
        
        ASSIGN
            objUser:UserId     = lhCP:QUALIFIED-USER-ID
            objUser:Roles      = lhCP:ROLES
            objUser:LoginState = STRING(lhCP:LOGIN-STATE).
        
        RETURN objUser.  

        CATCH err AS Progress.Lang.Error :
           Loggers:errorLog("E105", err:GetMessage(1), PROGRAM-NAME(1)).
           UNDO, THROW err.
        END CATCH.
        
    END METHOD.
    
    
END CLASS.