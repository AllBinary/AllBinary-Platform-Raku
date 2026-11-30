# Generated Code Do Not Modify
# package org.allbinary.business.user.address
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShippingAddressData;
my $jsf_ShippingAddressData__SETTOBILLINGADDRESS = 'Set To Billing Address';
my $jsf_ShippingAddressData__SELECT = 'Select Shipping Address';
my $jsf_ShippingAddressData__SELECTNAME = 'SELECTSHIPPINGADDRESS';
my $jsf_ShippingAddressData__MULTIPLE = 'SHIPPINGADDRESSES';
my $jsf_ShippingAddressData__SHIPPINGADDRESSES = 'SHIPPINGADDRESSES';
my $jsf_ShippingAddressData__SHIPPINGADDRESS = 'SHIPPINGADDRESS';
my $jsf_ShippingAddressData__ID = 'SHIPPINGADDRESS_ID';
my $jsf_ShippingAddressData__ADDRESS = 'SHIPPINGADDRESS_ADDRESS';
my $jsf_ShippingAddressData__NAME = 'SHIPPINGADDRESS_NAME';
my $jsf_ShippingAddressData__STREET = 'SHIPPINGADDRESS_STREET';
my $jsf_ShippingAddressData__CITY = 'SHIPPINGADDRESS_CITY';
my $jsf_ShippingAddressData__STATE = 'SHIPPINGADDRESS_STATE';
my $jsf_ShippingAddressData__CODE = 'SHIPPINGADDRESS_CODE';
my $jsf_ShippingAddressData__COUNTRY = 'SHIPPINGADDRESS_COUNTRY';
my $jsf_ShippingAddressData__TAX = 'SHIPPINGADDRESS_TAX';

class org::allbinary::business::user::address::ShippingAddressData is java::lang::Object {

    submethod TWEAK() { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; }

    method jclinit() {
        return if $jci_ShippingAddressData;
        $jci_ShippingAddressData = True;
    }
    method jsget_SETTOBILLINGADDRESS() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__SETTOBILLINGADDRESS }
    method jsget_SELECT() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__SELECT }
    method jsget_SELECTNAME() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__SELECTNAME }
    method jsget_MULTIPLE() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__MULTIPLE }
    method jsget_SHIPPINGADDRESSES() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__SHIPPINGADDRESSES }
    method jsget_SHIPPINGADDRESS() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__SHIPPINGADDRESS }
    method jsget_ID() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__ID }
    method jsget_ADDRESS() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__ADDRESS }
    method jsget_NAME() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__NAME }
    method jsget_STREET() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__STREET }
    method jsget_CITY() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__CITY }
    method jsget_STATE() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__STATE }
    method jsget_CODE() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__CODE }
    method jsget_COUNTRY() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__COUNTRY }
    method jsget_TAX() is rw { $jci_ShippingAddressData or org::allbinary::business::user::address::ShippingAddressData.jclinit; $jsf_ShippingAddressData__TAX }

    method initFields_ShippingAddressData() {
        self;
    }
    method jinit_ShippingAddressData_0() {
        self.jinit_Object_0();
        self.initFields_ShippingAddressData();
        self;
    }
}


JR.register('org::allbinary::business::user::address::ShippingAddressData', org::allbinary::business::user::address::ShippingAddressData);

