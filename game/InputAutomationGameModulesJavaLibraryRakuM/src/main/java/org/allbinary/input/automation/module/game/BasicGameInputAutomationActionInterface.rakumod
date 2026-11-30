# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::InputAutomationActionInterface;
my $jci_BasicGameInputAutomationActionInterface;

role org::allbinary::input::automation::module::game::BasicGameInputAutomationActionInterface does org::allbinary::input::automation::module::InputAutomationActionInterface {
}

class org::allbinary::input::automation::module::game::BasicGameInputAutomationActionInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BasicGameInputAutomationActionInterface;
        $jci_BasicGameInputAutomationActionInterface = True;
    }
    
    
}


JR.register('org::allbinary::input::automation::module::game::BasicGameInputAutomationActionInterface', org::allbinary::input::automation::module::game::BasicGameInputAutomationActionInterface);
JR.register('org::allbinary::input::automation::module::game::BasicGameInputAutomationActionInterface_jstatics', org::allbinary::input::automation::module::game::BasicGameInputAutomationActionInterface_jstatics);
#jdeclare: attack_1 target_1

