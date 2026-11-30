# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserConfigurationInterface;

role org::allbinary::business::user::modules::configuration::UserConfigurationInterface {
}

class org::allbinary::business::user::modules::configuration::UserConfigurationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UserConfigurationInterface;
        $jci_UserConfigurationInterface = True;
    }
    
    
    
    
    
    
}


JR.register('org::allbinary::business::user::modules::configuration::UserConfigurationInterface', org::allbinary::business::user::modules::configuration::UserConfigurationInterface);
JR.register('org::allbinary::business::user::modules::configuration::UserConfigurationInterface_jstatics', org::allbinary::business::user::modules::configuration::UserConfigurationInterface_jstatics);
#jdeclare: getUserEmailConfigurationInterface_0 setUserEmailConfigurationInterface_1 getTimeCreated_0 getTimeLastModified_0 setTimeCreated_1 setTimeLastModified_1

