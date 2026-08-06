
/*------------------------------------------------------------------------
   File        : ResponseLog
   Author(s)   : Ramesh Chand Rebari
   Created     : Tue Jul 28 16:50:59 AST 2026
   Purpose     : Log the Response messages
 ----------------------------------------------------------------------*/
 
USING Progress.Lang.*.
USING Progress.Json.ObjectModel.*.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS common.ResponseLog FINAL:
    
    DEFINE STREAM sErr.
    DEFINE STREAM sLog.
        
    METHOD PUBLIC STATIC VOID mResponseLog(
        INPUT iTestName AS CHARACTER,
        INPUT icLogText AS CHARACTER,
        INPUT iResponse AS JsonObject):
        
        DEFINE VARIABLE lcRespJSON AS LONGCHAR NO-UNDO.
        
        OUTPUT STREAM sErr TO VALUE("logs\UnitTestResults.logs") APPEND.
        
        iResponse:WRITE(lcRespJSON, TRUE).

        EXPORT STREAM sErr STRING(NOW) + " | " + 
            iTestName   + " | " + 
            icLogText   + " | " +
            "Status: "  + iResponse:GetCharacter("status") + " | " + 
            "Data: "    + STRING(lcRespJSON)
            SKIP.
       
        FINALLY:
            OUTPUT STREAM sErr CLOSE.         
        END FINALLY.
        
    END METHOD.
    
    METHOD PUBLIC STATIC VOID mLogMsg(
        INPUT iTestName AS CHARACTER,
        INPUT icLogText AS CHARACTER):
        
        OUTPUT STREAM sLog TO VALUE("logs\EventMessages.logs") APPEND.
        
        EXPORT STREAM sLog STRING(NOW) + " | " + 
            iTestName   + " | " + 
            icLogText 
            SKIP.
        
        FINALLY:
            OUTPUT STREAM sLog CLOSE.
        END FINALLY.  
        
    END METHOD. 

END CLASS.