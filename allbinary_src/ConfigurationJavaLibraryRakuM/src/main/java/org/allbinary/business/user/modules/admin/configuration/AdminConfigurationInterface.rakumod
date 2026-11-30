# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdminConfigurationInterface;

role org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface {
}

class org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AdminConfigurationInterface;
        $jci_AdminConfigurationInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface', org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface);
JR.register('org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface_jstatics', org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface_jstatics);
#jdeclare: write_0 getContextConfigurationInterface_0 setContextConfigurationInterface_1

