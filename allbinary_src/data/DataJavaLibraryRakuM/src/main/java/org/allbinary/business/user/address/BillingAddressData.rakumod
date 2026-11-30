# Generated Code Do Not Modify
# package org.allbinary.business.user.address
use v6.d;
need JR;
need java::lang::Object;
my $jci_BillingAddressData;
my $jsf_BillingAddressData__MAX = 255;
my $jsf_BillingAddressData__MIN = 0;
my $jsf_BillingAddressData__MULTIPLE = 'BILLINGADDRESSES';
my $jsf_BillingAddressData__STATES = 'BILLINGADDRESS_STATES';
my $jsf_BillingAddressData__SETTOSHIPPINGADDRESS = 'Set To Shipping Address';
my $jsf_BillingAddressData__SELECT = 'Select Billing Address';
my $jsf_BillingAddressData__SETTOSHIPPINGADDRESSNAME = 'SETTOSHIPPINGADDRESS';
my $jsf_BillingAddressData__BILLINGADDRESSES = 'BILLINGADDRESSES';
my $jsf_BillingAddressData__BILLINGADDRESS = 'BILLINGADDRESS';
my $jsf_BillingAddressData__ID = 'BILLINGADDRESS_ID';
my $jsf_BillingAddressData__ADDRESS = 'BILLINGADDRESS_ADDRESS';
my $jsf_BillingAddressData__NAME = 'BILLINGADDRESS_NAME';
my $jsf_BillingAddressData__STREET = 'BILLINGADDRESS_STREET';
my $jsf_BillingAddressData__CITY = 'BILLINGADDRESS_CITY';
my $jsf_BillingAddressData__STATE = 'BILLINGADDRESS_STATE';
my $jsf_BillingAddressData__CODE = 'BILLINGADDRESS_CODE';
my $jsf_BillingAddressData__COUNTRY = 'BILLINGADDRESS_COUNTRY';

class org::allbinary::business::user::address::BillingAddressData is java::lang::Object {

    submethod TWEAK() { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; }

    method jclinit() {
        return if $jci_BillingAddressData;
        $jci_BillingAddressData = True;
    }
    method jsget_MAX() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__MAX }
    method jsget_MIN() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__MIN }
    method jsget_MULTIPLE() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__MULTIPLE }
    method jsget_STATES() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__STATES }
    method jsget_SETTOSHIPPINGADDRESS() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__SETTOSHIPPINGADDRESS }
    method jsget_SELECT() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__SELECT }
    method jsget_SETTOSHIPPINGADDRESSNAME() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__SETTOSHIPPINGADDRESSNAME }
    method jsget_BILLINGADDRESSES() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__BILLINGADDRESSES }
    method jsget_BILLINGADDRESS() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__BILLINGADDRESS }
    method jsget_ID() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__ID }
    method jsget_ADDRESS() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__ADDRESS }
    method jsget_NAME() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__NAME }
    method jsget_STREET() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__STREET }
    method jsget_CITY() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__CITY }
    method jsget_STATE() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__STATE }
    method jsget_CODE() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__CODE }
    method jsget_COUNTRY() is rw { $jci_BillingAddressData or org::allbinary::business::user::address::BillingAddressData.jclinit; $jsf_BillingAddressData__COUNTRY }

    method initFields_BillingAddressData() {
        self;
    }
    method jinit_BillingAddressData_0() {
        self.jinit_Object_0();
        self.initFields_BillingAddressData();
        self;
    }
}


JR.register('org::allbinary::business::user::address::BillingAddressData', org::allbinary::business::user::address::BillingAddressData);

