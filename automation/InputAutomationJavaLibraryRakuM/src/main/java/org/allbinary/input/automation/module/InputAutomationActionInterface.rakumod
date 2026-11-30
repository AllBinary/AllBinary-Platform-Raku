# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationActionInterface;

role org::allbinary::input::automation::module::InputAutomationActionInterface {
}

class org::allbinary::input::automation::module::InputAutomationActionInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InputAutomationActionInterface;
        $jci_InputAutomationActionInterface = True;
    }
}


JR.register('org::allbinary::input::automation::module::InputAutomationActionInterface', org::allbinary::input::automation::module::InputAutomationActionInterface);
JR.register('org::allbinary::input::automation::module::InputAutomationActionInterface_jstatics', org::allbinary::input::automation::module::InputAutomationActionInterface_jstatics);

