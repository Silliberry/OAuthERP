 /*------------------------------------------------------------------------
   File        : UserContext
   Author(s)   : Ramesh Chand Rebari
   Created     : Wed Jul 22 15:36:59 AST 2026
   Purpose     : User context informations
   Notes       : v1 - 2026
 ----------------------------------------------------------------------*/
 
USING Progress.Lang.*.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS common.UserContext: 

    DEFINE PUBLIC PROPERTY UserId AS CHARACTER NO-UNDO
        GET.
        SET.

    DEFINE PUBLIC PROPERTY Roles AS CHARACTER NO-UNDO
        GET.
        SET.

    DEFINE PUBLIC PROPERTY LoginState AS CHARACTER NO-UNDO
        GET.
        SET.
        
END CLASS.