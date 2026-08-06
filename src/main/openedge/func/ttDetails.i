{func/ttEmpCustDetails.i}

DEFINE DATASET dsCustomer  FOR ttCustomer.
DEFINE DATASET dsOrder     FOR ttOrder.
DEFINE DATASET dsOrderLine FOR ttOrderLine.
DEFINE DATASET dsItem      FOR ttItem.


DEFINE DATA-SOURCE dsrcCustomer  FOR Customer.     
DEFINE DATA-SOURCE dsrcOrder     FOR Order.     
DEFINE DATA-SOURCE dsrcOrderLine FOR OrderLine.     
DEFINE DATA-SOURCE dsrcItem      FOR Item.     