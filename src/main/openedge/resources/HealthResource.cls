 
 /*------------------------------------------------------------------------
    File        : HealthResource
    Author(s)   : Ramesh Chand Rebari
    Created     : Thu Jul 16 10:33:50 AST 2026
    Purpose     : Check the connection to PASOE with REST before actual 
                  connection to PASOE
  ----------------------------------------------------------------------*/
  
@program FILE(name="HealthResource.cls", module="AppServer").
@openapi.openedge.export FILE(type="REST", executionMode="singleton", useReturnValue="false", writeDataSetBeforeImage="false").
@progress.service.resource FILE(name="HealthResource", URI="/HealthResource", schemaName="dsHealthResource", schemaFile="").

USING Progress.Lang.*.
USING Progress.Json.ObjectModel.JsonObject.
USING services.HealthService.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS resources.HealthResource:
    
    DEFINE PRIVATE VARIABLE oHealthService AS HealthService NO-UNDO.
    
    CONSTRUCTOR PUBLIC HealthResource():
            
        oHealthService = NEW HealthService().
    
    END CONSTRUCTOR.
                 
    @openapi.openedge.export(type="REST", useReturnValue="false", writeDataSetBeforeImage="false").
    @progress.service.resourceMapping(type="REST", operation="GetHealth", URI="", alias="", mediaType="application/json"). 
    METHOD PUBLIC JsonObject CheckHealthResource():
        
        DEFINE VARIABLE jsHealthResp AS jsonObject NO-UNDO.
        
        jsHealthResp = oHealthService:GetHealth(). 
        RETURN jsHealthResp.
           
        CATCH err AS Progress.Lang.Error :
            jsHealthResp = NEW JsonObject().
            jsHealthResp:Add("status", "NOK").
            jsHealthResp:Add("error", err:GetMessage(1)).
            RETURN jsHealthResp. 
        END CATCH.
        
    END METHOD.
    
END CLASS.

