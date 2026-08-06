{func/ttEmpCustDetails.i}

DEFINE DATASET dsCustomerDetails 
    FOR ttCustomer, ttOrder, ttOrderLine, ttItem
    DATA-RELATION drCustOrder FOR ttCustomer, ttOrder
    RELATION-FIELDS(CustNum, CustNum)
    DATA-RELATION drOrderOrderLine FOR ttOrder, ttOrderLine
    RELATION-FIELDS(OrderNum, OrderNum)
    DATA-RELATION drOrderLineItem FOR ttOrderLine, ttItem
    RELATION-FIELDS(ItemNum, ItemNum).


DEFINE DATA-SOURCE dsrcCustomerDetails FOR Customer, Order, OrderLine, Item .

BUFFER ttEmployee:ATTACH-DATA-SOURCE(DATA-SOURCE dsrcEmployee:HANDLE).

BUFFER ttCustomer:ATTACH-DATA-SOURCE(DATA-SOURCE dsrcCustomerDetails:HANDLE).
BUFFER ttOrder:ATTACH-DATA-SOURCE(DATA-SOURCE dsrcCustomerDetails:HANDLE).
BUFFER ttOrderLine:ATTACH-DATA-SOURCE(DATA-SOURCE dsrcCustomerDetails:HANDLE).
BUFFER ttItem:ATTACH-DATA-SOURCE(DATA-SOURCE dsrcCustomerDetails:HANDLE).


