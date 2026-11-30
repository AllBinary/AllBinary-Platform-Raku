# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdminConfigurationData;
my $jsf_AdminConfigurationData__CONTEXTNAME = 'Admin';

class org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData is java::lang::Object {

    submethod TWEAK() { $jci_AdminConfigurationData or org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData.jclinit; }

    method jclinit() {
        return if $jci_AdminConfigurationData;
        $jci_AdminConfigurationData = True;
    }
    method jsget_CONTEXTNAME() is rw { $jci_AdminConfigurationData or org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData.jclinit; $jsf_AdminConfigurationData__CONTEXTNAME }

    method initFields_AdminConfigurationData() {
        self;
    }

    method jinit_AdminConfigurationData_0() {
        self.jinit_Object_0();
        self.initFields_AdminConfigurationData();
        self;
    }
}


JR.register('org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData', org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData);

