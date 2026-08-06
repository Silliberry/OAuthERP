/*------------------------------------------------------------------------
   File        : HealthResource
   Author(s)   : Ramesh Chand Rebari
   Created     : Thu Jul 16 13:22:38 AST 2026
   Purpose     : Unit Test for check the connection to PASOE with REST before actual 
                 connection to PASOE
   Notes       : 
  ----------------------------------------------------------------------*/

BLOCK-LEVEL ON ERROR UNDO, THROW.

USING Progress.Lang.*.
USING OpenEdge.Core.Assert.
USING Progress.Json.ObjectModel.*.
USING resources.HealthResource.
USING common.ResponseLog.

CLASS UnitTest.HealthResourceTest: 

    DEFINE PRIVATE VARIABLE objHealth AS HealthResource NO-UNDO.
    DEFINE VARIABLE hProc             AS HANDLE         NO-UNDO.
        
    @before.
    METHOD PUBLIC VOID SetUp():
        objHealth = NEW HealthResource().
        
    END METHOD.    
    
    @Test.
    METHOD PUBLIC VOID CheckHealth_Success( ):
        
        DEFINE VARIABLE response  AS jsonObject     NO-UNDO.
      
        response = objHealth:CheckHealthResource().
        Assert:Equals("OK", response:GetCharacter("status")).
        Assert:Equals("Database is connected!", response:GetCharacter("DBStatus")).
        
        ResponseLog:mResponseLog(PROGRAM-NAME(1), "", response).
        
    END METHOD.
    
    @Test.
    METHOD PUBLIC VOID CheckHealth_NoDatabase( ):
        DEFINE VARIABLE response AS JsonObject NO-UNDO.
        
        response = objHealth:CheckHealthResource().
        
        IF response:Has("NOK") THEN 
        DO:
            Assert:Equals("NOK", response:GetCharacter("status")).
            Assert:Equals("Please, Check DB is not connected!", response:GetCharacter("DBStatus")).
            ResponseLog:mResponseLog(PROGRAM-NAME(1), "", response).
        END.
        
    END METHOD.
    
    @Test.
    METHOD PUBLIC VOID CheckHealth_CatchBlock( ):
        DEFINE VARIABLE response AS JsonObject NO-UNDO.
        
        response = objHealth:CheckHealthResource().
       
        IF response:Has("error") THEN 
        DO:
            Assert:Equals("NOK", response:GetCharacter("status")).
            Assert:NotNull(response:GetCharacter("error"), "Error message should not be empty").
            ResponseLog:mResponseLog(PROGRAM-NAME(1), "", response).
        
        END.
    END METHOD.
    
    
END CLASS.    
