# Generated Code Do Not Modify
# package org.allbinary.business.user.address
use v6.d;
need JR;
need java::lang::Object;
my $jci_StreetAddressData;
my $jsf_StreetAddressData__MAX = 255;
my $jsf_StreetAddressData__MIN = 0;
my $jsf_StreetAddressData__FORM = 'FORM';
my $jsf_StreetAddressData__STATES = 'STATES';
my $jsf_StreetAddressData__NUMBEROFADDRESSES = 'STREETADDRESS_NUMBEROFADDRESSES';
my $jsf_StreetAddressData__ID = 'STREETADDRESS_ID';
my $jsf_StreetAddressData__DEFAULT = 'STREETADDRESS_DEFAULT_ADDRESS';
my $jsf_StreetAddressData__ADDRESS = 'STREETADDRESS_ADDRESS';
my $jsf_StreetAddressData__NAME = 'STREETADDRESS_NAME';
my $jsf_StreetAddressData__STREET = 'STREETADDRESS_STREET';
my $jsf_StreetAddressData__CITY = 'STREETADDRESS_CITY';
my $jsf_StreetAddressData__STATE = 'STREETADDRESS_STATE';
my $jsf_StreetAddressData__CODE = 'STREETADDRESS_CODE';
my $jsf_StreetAddressData__COUNTRY = 'STREETADDRESS_COUNTRY';

class org::allbinary::business::user::address::StreetAddressData is java::lang::Object {

    submethod TWEAK() { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; }

    method jclinit() {
        return if $jci_StreetAddressData;
        $jci_StreetAddressData = True;
    }
    method jsget_MAX() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__MAX }
    method jsget_MIN() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__MIN }
    method jsget_FORM() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__FORM }
    method jsget_STATES() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__STATES }
    method jsget_NUMBEROFADDRESSES() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__NUMBEROFADDRESSES }
    method jsget_ID() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__ID }
    method jsget_DEFAULT() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__DEFAULT }
    method jsget_ADDRESS() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__ADDRESS }
    method jsget_NAME() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__NAME }
    method jsget_STREET() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__STREET }
    method jsget_CITY() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__CITY }
    method jsget_STATE() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__STATE }
    method jsget_CODE() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__CODE }
    method jsget_COUNTRY() is rw { $jci_StreetAddressData or org::allbinary::business::user::address::StreetAddressData.jclinit; $jsf_StreetAddressData__COUNTRY }

    method initFields_StreetAddressData() {
        self;
    }
    method jinit_StreetAddressData_0() {
        self.jinit_Object_0();
        self.initFields_StreetAddressData();
        self;
    }
}


JR.register('org::allbinary::business::user::address::StreetAddressData', org::allbinary::business::user::address::StreetAddressData);

