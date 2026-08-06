 
/*------------------------------------------------------------------------
   File        : EmployeeResource
   Author(s)   : Ramesh Chand Rebari
   Created     : Thu Jul 16 11:48:33 AST 2026
   Purpose     : Employees CRUD operations
   Notes       : v1 - 2026
 ----------------------------------------------------------------------*/
  
@program FILE(name="EmployeeResource.cls", module="AppServer").
@openapi.openedge.export FILE(type="REST", executionMode="singleton", useReturnValue="false", writeDataSetBeforeImage="false").
@progress.service.resource FILE(name="EmployeeResource", URI="/EmployeeResource", schemaName="dsEmployee", schemaFile="").

USING Progress.Lang.*.
USING OpenEdge.BusinessLogic.BusinessEntity.
USING Progress.Json.ObjectModel.JsonObject.
USING common.SessionContext.
USING common.UserContext.
USING common.Loggers.
USING services.EmployeeService. 
USING common.ISessionProvider. 
USING common.ResponseLog.

BLOCK-LEVEL ON ERROR UNDO, THROW.
                
CLASS resources.EmployeeResource INHERITS BusinessEntity:
    
    {func/ttEmployee.i}
   
    DEFINE PUBLIC PROPERTY SessionProvider AS ISessionProvider NO-UNDO 
    GET. 
    SET.
    
    DEFINE PRIVATE VARIABLE oEmpService   AS EmployeeService  NO-UNDO.
    DEFINE PRIVATE VARIABLE oUserContext  AS UserContext      NO-UNDO.
    
    CONSTRUCTOR PUBLIC EmployeeResource (  ):
        
        DEFINE VARIABLE hDataSourceArray AS HANDLE    NO-UNDO EXTENT 1.
        DEFINE VARIABLE cSkipListArray   AS CHARACTER NO-UNDO EXTENT 1.
        
        SUPER (DATASET dsEmployee:HANDLE).
       
        ASSIGN 
            hDataSourceArray[1]       = DATA-SOURCE dsrcEmployee:HANDLE
            cSkipListArray[1]         = "EmpNum"
            THIS-OBJECT:ProDataSource = hDataSourceArray
            THIS-OBJECT:SkipList      = cSkipListArray
            SessionProvider           = NEW SessionContext()     
            oEmpService               = NEW EmployeeService()
           . 

    END CONSTRUCTOR.
    
  
    @openapi.openedge.export(type="REST", useReturnValue="false", writeDataSetBeforeImage="true").
    @progress.service.resourceMapping(type="REST", operation="read", URI="", alias="", mediaType="application/json"). 
    
    METHOD PUBLIC VOID ReadEmployeeResource(
        INPUT filter AS CHARACTER, 
        OUTPUT DATASET dsEmployee):   
 
        DEFINE VARIABLE hRequestDs AS HANDLE NO-UNDO.
        DEFINE VARIABLE iCount AS INTEGER NO-UNDO.
        DEFINE VARIABLE qEmp AS HANDLE NO-UNDO.
        DEFINE VARIABLE hEmpBuffer AS HANDLE NO-UNDO.
        
        hRequestDs = DATASET dsEmployee:HANDLE.

        DO ON ERROR UNDO, THROW:
            oUserContext = SessionProvider:GetCurrentUser().
            oEmpService:GetAccessibleEmployees(INPUT oUserContext, INPUT hRequestDs).
        END.
        /*                                    
        ResponseLog:mLogMsg(PROGRAM-NAME(1),
            SUBSTITUTE("Success ReadEmployee | EmpNum=&1 | Name=&2 ",
            ttEmployee.EmpNum,
            ttEmployee.FirstName
            )).
       
        hEmpBuffer = hRequestDs:GET-BUFFER-HANDLE("ttEmployee").
           
        CREATE QUERY qEmp.
        qEmp:SET-BUFFERS(hEmpBuffer).
        qEmp:QUERY-PREPARE("For each ttEmployee").
        qEmp:QUERY-OPEN().
        qEmp:GET-FIRST().
        
        iCount = 0.
        REPEAT WHILE NOT qEmp:QUERY-OFF-END:
            iCount = iCount + 1.
            ResponseLog:mLogMsg(STRING(hEmpBuffer:BUFFER-FIELD ("EmpNum"):BUFFER-VALUE),
                                STRING(hEmpBuffer:BUFFER-FIELD ("FirstName"):BUFFER-VALUE)).
            iCount = iCount + 1.
                                
            qEmp:GET-NEXT().
     
        END.
   
        
        ResponseLog:mLogMsg("", STRING(iCount)).
        */
        CATCH err AS Progress.Lang.Error :
           Loggers:errorLog("E101", err:GetMessage(1), PROGRAM-NAME(1)).
           UNDO, THROW err.
        END CATCH.
            
    END METHOD.
      /*  
    @openapi.openedge.export(type="REST", useReturnValue="false", writeDataSetBeforeImage="true").
    @progress.service.resourceMapping(type="REST", operation="create", URI="", alias="", mediaType="application/json").
  
    METHOD PUBLIC VOID CreateEmployeeResource(INPUT-OUTPUT DATASET dsEmployee):                                  
        SUPER:CreateCustomer(INPUT-OUTPUT dsEmployee).    
        
    END METHOD.    
    
    @openapi.openedge.export(type="REST", useReturnValue="false", writeDataSetBeforeImage="true").
    @progress.service.resourceMapping(type="REST", operation="update", URI="", alias="", mediaType="application/json").
    
    METHOD PUBLIC VOID UpdateEmployeeResource(INPUT-OUTPUT DATASET dsEmployee):            
        SUPER:UpdateCustomer(INPUT-OUTPUT dsEmployee).
    END METHOD.
    
    @openapi.openedge.export(type="REST", useReturnValue="false", writeDataSetBeforeImage="true").
    @progress.service.resourceMapping(type="REST", operation="delete", URI="", alias="", mediaType="application/json").
    
    METHOD PUBLIC VOID DeleteEmployeeResource(INPUT-OUTPUT DATASET dsEmployee):                    
        SUPER:DeleteCustomer(INPUT-OUTPUT dsEmployee).
        
    END METHOD.
   
    DESTRUCTOR PUBLIC EmployeeResource ( ):
        IF VALID-OBJECT(ObjSessionContext) THEN 
            DELETE OBJECT ObjSessionContext.
        IF VALID-OBJECT(ObjEmployee) THEN 
            DELETE OBJECT ObjEmployee.
        IF VALID-OBJECT(objUserContext) THEN 
            DELETE OBJECT ObjEmployee.
    END DESTRUCTOR. */

END CLASS.
