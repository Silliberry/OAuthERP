/*---------------------
ttEmployee.i
----------------------*/

DEFINE PRIVATE TEMP-TABLE ttEmployee NO-UNDO LIKE Employee.

DEFINE PRIVATE DATASET dsEmployee FOR ttEmployee.
DEFINE PRIVATE DATA-SOURCE dsrcEmployee FOR Employee.
