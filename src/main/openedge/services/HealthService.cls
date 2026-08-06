 
/*------------------------------------------------------------------------
   File        : HealthService
   Author(s)   : Ramesh Chand Rebari
   Created     : Thu Jul 16 10:38:50 AST 2026
   Purpose     : To check the connecitivity for the depending services 
   Notes       : 
 ----------------------------------------------------------------------*/

USING PROGRESS.Lang.*.
USING Progress.Json.ObjectModel.JsonObject.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS services.HealthService:
    
    METHOD PUBLIC JsonObject GetHealth():
        
         DEFINE VARIABLE dbStatus     AS LOGICAL     NO-UNDO INIT FALSE.
         DEFINE VARIABLE healthStatus AS CHARACTER   NO-UNDO.
         DEFINE VARIABLE health       AS CHARACTER   NO-UNDO INIT "NOK".
         DEFINE VARIABLE jsStatus     AS JsonObject  NO-UNDO.
         DEFINE VARIABLE jsDBStatus   AS JsonObject  NO-UNDO.
                 
         dbStatus = CONNECTED('sports2000').
         
         IF dbStatus THEN DO:
            ASSIGN healthStatus = "Database is connected!"
                   health = "OK".
         END.   
         ELSE
            ASSIGN 
                healthStatus = "Please, Check DB is not connected!".
             
         jsDBStatus = NEW JsonObject().
         jsDBStatus:ADD("status", health).
         jsDBStatus:ADD("DBStatus", healthStatus).
        
         
         RETURN jsDBStatus.
         
         CATCH err AS Progress.Lang.Error:
             jsStatus = NEW JsonObject().
             jsStatus:ADD("status", "NOK").
             jsStatus:ADD("error", err:GetMessage(1)).
             RETURN jsStatus.
         END CATCH.
                
     END METHOD.
  
END CLASS.    
   