# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface;
my $jci_ProfileActionScriptInputInterface;

role org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface does org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface {
}

class org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ProfileActionScriptInputInterface;
        $jci_ProfileActionScriptInputInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface', org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface_jstatics', org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface_jstatics);
#jdeclare: setInputRobotInterface_1 getInputRobotInterface_0 getTime_0 setTime_1

