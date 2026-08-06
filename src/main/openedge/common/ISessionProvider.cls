
/*------------------------------------------------------------------------
    File        : ISessionProvider
  ----------------------------------------------------------------------*/

USING Progress.Lang.*.
USING common.UserContext.

INTERFACE common.ISessionProvider:  

    METHOD PUBLIC UserContext GetCurrentUser().
              
END INTERFACE.