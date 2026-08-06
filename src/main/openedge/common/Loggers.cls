 /*------------------------------------------------------------------------
    File        : Loggers.cls
    Author(s)   : Ramesh Chand Rebari
    Created     : Wed Jul 22 17:05:06 AST 2026
    Purpose     : Log the Error messages
  ----------------------------------------------------------------------*/
  
USING Progress.Lang.*.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS common.Loggers FINAL:
    
    DEFINE STREAM sErr.
        
    METHOD PUBLIC STATIC VOID ErrorLog(
        INPUT icErrorCode AS CHARACTER,
        INPUT icResponse  AS CHARACTER,
        INPUT icTestName  AS CHARACTER):
        
        OUTPUT STREAM sErr TO VALUE("logs/ErrorLogs.logs") APPEND.
        
        EXPORT STREAM sErr STRING(NOW) + " | " + icErrorCode + " | " +
            icTestName + " | Error: " + icResponse SKIP.
        OUTPUT STREAM sErr CLOSE.

    END METHOD.

END CLASS.
