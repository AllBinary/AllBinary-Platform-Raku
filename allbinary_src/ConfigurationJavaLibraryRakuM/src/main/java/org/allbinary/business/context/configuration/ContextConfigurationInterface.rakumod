# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_ContextConfigurationInterface;

role org::allbinary::business::context::configuration::ContextConfigurationInterface {
}

class org::allbinary::business::context::configuration::ContextConfigurationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ContextConfigurationInterface;
        $jci_ContextConfigurationInterface = True;
    }
    
    
}


JR.register('org::allbinary::business::context::configuration::ContextConfigurationInterface', org::allbinary::business::context::configuration::ContextConfigurationInterface);
JR.register('org::allbinary::business::context::configuration::ContextConfigurationInterface_jstatics', org::allbinary::business::context::configuration::ContextConfigurationInterface_jstatics);
#jdeclare: getEmailServerConfigurationInterface_0 setEmailServerConfigurationInterface_1

