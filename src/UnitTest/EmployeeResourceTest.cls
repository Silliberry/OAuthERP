/*------------------------------------------------------------------------
  File        : EmployeeResource
  Author(s)   : Ramesh Chand Rebari
  Created     : Tue Jul 21 11:36:11 AST 2026
  Purpose     : Unit Test for EmployeeResource.cls
  Notes       : 
 ----------------------------------------------------------------------*/
BLOCK-LEVEL ON ERROR UNDO, THROW.

USING Progress.Lang.*.
USING OpenEdge.Core.Assert.
USING Progress.Json.ObjectModel.*.
USING resources.EmployeeResource.
USING common.UserContext.
USING common.ResponseLog.
USING common.TestSessionContext.

CLASS UnitTest.EmployeeResourceTest:
    
    {func/ttEmployee.i}
    
    DEFINE PRIVATE VARIABLE lcLogMessage AS CHARACTER          NO-UNDO.
    DEFINE PRIVATE VARIABLE oTestSession AS TestSessionContext NO-UNDO.
    DEFINE PRIVATE VARIABLE objUser      AS UserContext        NO-UNDO.
    DEFINE PRIVATE VARIABLE oResourceEmp AS EmployeeResource   NO-UNDO.
   
    @before.
    METHOD PUBLIC VOID SetUp():
        ASSIGN 
            oTestSession = NEW TestSessionContext()
            oResourceEmp = NEW EmployeeResource()
            objUser      = NEW UserContext().
    END METHOD.
    
    @Test.
    METHOD PUBLIC VOID ReadEmployee():
        
        DEFINE VARIABLE hBuffer AS HANDLE NO-UNDO.
        DEFINE VARIABLE hEmpBuffer AS HANDLE.
        DEFINE VARIABLE hEmp AS HANDLE NO-UNDO.
        DEFINE VARIABLE iCount AS INTEGER INIT 0.
        
        ASSIGN 
            objUser:UserId = "45"
            objUser:Roles  = "ROLE_HR". /* In case of one fetch make this other than HR/Manager */
        
        oTestSession:TestUser = objUser. 
        oResourceEmp:SessionProvider = oTestSession.
        
        oResourceEmp:ReadEmployeeResource(INPUT "", OUTPUT DATASET dsEmployee).
        
        /* hEmpBuffer = DATASET dsEmployee:HANDLE:GET-BUFFER-HANDLE("ttEmployee").
          
        CREATE QUERY hEmp.
        hEmp:SET-BUFFERS (hEmpBuffer).
        hEmp:QUERY-PREPARE ("for each ttEmployee").
        hEmp:QUERY-OPEN ().
        hEmp:GET-FIRST().
        
        DO WHILE NOT  hEmp:QUERY-OFF-END:
            iCount = iCount + 1.
            ResponseLog:mLogMsg(STRING(hEmpBuffer:BUFFER-FIELD("EmpNum"):BUFFER-VALUE),
            STRING(hEmpBuffer:BUFFER-FIELD("FirstName"):BUFFER-VALUE) + ":" + string(iCount)).
            hEmp:GET-NEXT().
        END.    
         
        lcLogMessage = SUBSTITUTE(
            "Success ReadEmployee | EmpNum=&1 | Name=&2",
            ttEmployee.EmpNum,
            ttEmployee.FirstName
            ).

        ResponseLog:mLogMsg(PROGRAM-NAME(1), lcLogMessage).
        */ 
       Assert:IsTrue(TEMP-TABLE ttEmployee:HAS-RECORDS).
       /* To test one record, In this case you have to  make role other than HR/Manager */
       /* Assert:Equals(1, iCount). */
       
       /* To test more than one record */  
      // Assert:IsTrue(iCount > 1).   
        
    END METHOD.
   
END CLASS.