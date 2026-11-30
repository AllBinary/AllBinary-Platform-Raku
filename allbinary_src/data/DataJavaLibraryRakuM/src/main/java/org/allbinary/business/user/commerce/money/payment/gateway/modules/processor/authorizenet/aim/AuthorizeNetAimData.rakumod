# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim
use v6.d;
need JR;
need java::lang::Object;
my $jci_AuthorizeNetAimData;
my $jsf_AuthorizeNetAimData__X_DELIM_DATA = 'x_delim_data';
my $jsf_AuthorizeNetAimData__X_DELIM_CHAR = 'x_delim_char';
my $jsf_AuthorizeNetAimData__X_ENCAP_CHAR = 'x_encap_char';
my $jsf_AuthorizeNetAimData__X_AUTHENTICATION_INDICATOR = 'x_authentication_indicator';
my $jsf_AuthorizeNetAimData__X_CARDHOLDER_AUTHENTICATION_VALUE = 'x_cardholder_authentication_value';
my $jsf_AuthorizeNetAimData__X_DRIVERS_LICENSE_NUM = 'x_drivers_license_num';
my $jsf_AuthorizeNetAimData__X_DRIVERS_LICENSE_STATE = 'x_drivers_license_state';
my $jsf_AuthorizeNetAimData__X_DRIVERS_LICENSE_DOB = 'x_drivers_license_dob';

class org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData is java::lang::Object {

    submethod TWEAK() { $jci_AuthorizeNetAimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData.jclinit; }

    method jclinit() {
        return if $jci_AuthorizeNetAimData;
        $jci_AuthorizeNetAimData = True;
    }
    method jsget_X_DELIM_DATA() is rw { $jci_AuthorizeNetAimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData.jclinit; $jsf_AuthorizeNetAimData__X_DELIM_DATA }
    method jsget_X_DELIM_CHAR() is rw { $jci_AuthorizeNetAimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData.jclinit; $jsf_AuthorizeNetAimData__X_DELIM_CHAR }
    method jsget_X_ENCAP_CHAR() is rw { $jci_AuthorizeNetAimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData.jclinit; $jsf_AuthorizeNetAimData__X_ENCAP_CHAR }
    method jsget_X_AUTHENTICATION_INDICATOR() is rw { $jci_AuthorizeNetAimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData.jclinit; $jsf_AuthorizeNetAimData__X_AUTHENTICATION_INDICATOR }
    method jsget_X_CARDHOLDER_AUTHENTICATION_VALUE() is rw { $jci_AuthorizeNetAimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData.jclinit; $jsf_AuthorizeNetAimData__X_CARDHOLDER_AUTHENTICATION_VALUE }
    method jsget_X_DRIVERS_LICENSE_NUM() is rw { $jci_AuthorizeNetAimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData.jclinit; $jsf_AuthorizeNetAimData__X_DRIVERS_LICENSE_NUM }
    method jsget_X_DRIVERS_LICENSE_STATE() is rw { $jci_AuthorizeNetAimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData.jclinit; $jsf_AuthorizeNetAimData__X_DRIVERS_LICENSE_STATE }
    method jsget_X_DRIVERS_LICENSE_DOB() is rw { $jci_AuthorizeNetAimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData.jclinit; $jsf_AuthorizeNetAimData__X_DRIVERS_LICENSE_DOB }

    method initFields_AuthorizeNetAimData() {
        self;
    }
    method jinit_AuthorizeNetAimData_0() {
        self.jinit_Object_0();
        self.initFields_AuthorizeNetAimData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData', org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::aim::AuthorizeNetAimData);

