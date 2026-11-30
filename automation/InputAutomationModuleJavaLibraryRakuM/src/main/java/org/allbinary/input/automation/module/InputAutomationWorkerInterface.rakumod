# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationWorkerInterface;

role org::allbinary::input::automation::module::InputAutomationWorkerInterface {
}

class org::allbinary::input::automation::module::InputAutomationWorkerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InputAutomationWorkerInterface;
        $jci_InputAutomationWorkerInterface = True;
    }
}


JR.register('org::allbinary::input::automation::module::InputAutomationWorkerInterface', org::allbinary::input::automation::module::InputAutomationWorkerInterface);
JR.register('org::allbinary::input::automation::module::InputAutomationWorkerInterface_jstatics', org::allbinary::input::automation::module::InputAutomationWorkerInterface_jstatics);

