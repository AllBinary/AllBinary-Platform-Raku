# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface;
need org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface;
need org::allbinary::input::automation::actions::script::ProfileActionScriptItemInterface;
my $jci_ProfileActionScriptConditionInterface;

role org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface does org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface does org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface does org::allbinary::input::automation::actions::script::ProfileActionScriptItemInterface {
}

class org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ProfileActionScriptConditionInterface;
        $jci_ProfileActionScriptConditionInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface', org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface);
JR.register('org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface_jstatics', org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface_jstatics);
#jdeclare: addProcessor_1 removeProcessor_1 shouldProcess_1

