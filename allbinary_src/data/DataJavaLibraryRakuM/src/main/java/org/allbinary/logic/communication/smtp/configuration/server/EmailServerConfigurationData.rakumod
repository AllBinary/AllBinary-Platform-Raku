# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server
use v6.d;
need JR;
need java::lang::Object;
my $jci_EmailServerConfigurationData;
my $jsf_EmailServerConfigurationData__NAME = 'EMAIL_SERVER_CONFIGURATION_NAME';
my $jsf_EmailServerConfigurationData__SERVER = 'EMAIL_SERVER_CONFIGURATION_SERVER';
my $jsf_EmailServerConfigurationData__ACCOUNT = 'EMAIL_SERVER_CONFIGURATION_ACCOUNT';
my $jsf_EmailServerConfigurationData__PASSWORD = 'EMAIL_SERVER_CONFIGURATION_PASSWORD';

class org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData is java::lang::Object {

    submethod TWEAK() { $jci_EmailServerConfigurationData or org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData.jclinit; }

    method jclinit() {
        return if $jci_EmailServerConfigurationData;
        $jci_EmailServerConfigurationData = True;
    }
    method jsget_NAME() is rw { $jci_EmailServerConfigurationData or org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData.jclinit; $jsf_EmailServerConfigurationData__NAME }
    method jsget_SERVER() is rw { $jci_EmailServerConfigurationData or org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData.jclinit; $jsf_EmailServerConfigurationData__SERVER }
    method jsget_ACCOUNT() is rw { $jci_EmailServerConfigurationData or org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData.jclinit; $jsf_EmailServerConfigurationData__ACCOUNT }
    method jsget_PASSWORD() is rw { $jci_EmailServerConfigurationData or org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData.jclinit; $jsf_EmailServerConfigurationData__PASSWORD }

    method initFields_EmailServerConfigurationData() {
        self;
    }
    method jinit_EmailServerConfigurationData_0() {
        self.jinit_Object_0();
        self.initFields_EmailServerConfigurationData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData', org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData);

