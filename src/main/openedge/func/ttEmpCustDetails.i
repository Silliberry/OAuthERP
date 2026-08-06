/* ttEmpCustDetails.i 
*/

DEFINE TEMP-TABLE ttCustomer   LIKE Customer    NO-UNDO.
DEFINE TEMP-TABLE ttOrder      LIKE Order       NO-UNDO.
DEFINE TEMP-TABLE ttOrderLine  LIKE OrderLine   NO-UNDO.
DEFINE TEMP-TABLE ttItem       LIKE Item        NO-UNDO.