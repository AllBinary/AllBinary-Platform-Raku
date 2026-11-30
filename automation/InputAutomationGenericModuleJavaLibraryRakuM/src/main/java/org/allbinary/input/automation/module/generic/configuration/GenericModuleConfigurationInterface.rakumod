# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericModuleConfigurationInterface;

role org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationInterface {
}

class org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GenericModuleConfigurationInterface;
        $jci_GenericModuleConfigurationInterface = True;
    }
    
    
}


JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationInterface', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationInterface);
JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationInterface_jstatics', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationInterface_jstatics);
#jdeclare: getSelectedGenericProfile_0 setSelectedGenericProfile_1

