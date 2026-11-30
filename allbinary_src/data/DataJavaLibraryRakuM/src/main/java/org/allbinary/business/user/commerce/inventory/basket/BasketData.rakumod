# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.basket
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasketData;
my $jsf_BasketData__BASKET = 'BASKET';
my $jsf_BasketData__NAME = 'NAME';
my $jsf_BasketData__BASKETREVIEW = 'BASKET_REVIEW';
my $jsf_BasketData__TOTALWEIGHT = 'BASKET_TOTALWEIGTH';
my $jsf_BasketData__ITEMTOTAL = 'BASKET_ITEMTOTAL';
my $jsf_BasketData__ITEMTOTALINBASKET = 'BASKET_ITEMTOTALINBASKET';
my $jsf_BasketData__SUBTOTAL = 'BASKET_SUBTOTAL';
my $jsf_BasketData__ISEMPTY = 'BASKET_ISEMPTY';
my $jsf_BasketData__INSERT = 'BASKET_INSERT';
my $jsf_BasketData__DELETE = 'BASKET_DELETE';
my $jsf_BasketData__ADJUST = 'BASKET_ADJUST';

class org::allbinary::business::user::commerce::inventory::basket::BasketData is java::lang::Object {

    submethod TWEAK() { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; }

    method jclinit() {
        return if $jci_BasketData;
        $jci_BasketData = True;
    }
    method jsget_BASKET() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__BASKET }
    method jsget_NAME() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__NAME }
    method jsget_BASKETREVIEW() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__BASKETREVIEW }
    method jsget_TOTALWEIGHT() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__TOTALWEIGHT }
    method jsget_ITEMTOTAL() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__ITEMTOTAL }
    method jsget_ITEMTOTALINBASKET() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__ITEMTOTALINBASKET }
    method jsget_SUBTOTAL() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__SUBTOTAL }
    method jsget_ISEMPTY() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__ISEMPTY }
    method jsget_INSERT() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__INSERT }
    method jsget_DELETE() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__DELETE }
    method jsget_ADJUST() is rw { $jci_BasketData or org::allbinary::business::user::commerce::inventory::basket::BasketData.jclinit; $jsf_BasketData__ADJUST }

    method initFields_BasketData() {
        self;
    }
    method jinit_BasketData_0() {
        self.jinit_Object_0();
        self.initFields_BasketData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::basket::BasketData', org::allbinary::business::user::commerce::inventory::basket::BasketData);

