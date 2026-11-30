# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface;
my $jci_ProfileActionScriptOutputInterface;

role org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputInterface does org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface {
}

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ProfileActionScriptOutputInterface;
        $jci_ProfileActionScriptOutputInterface = True;
    }
}


JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputInterface', org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputInterface);
JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputInterface_jstatics', org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputInterface_jstatics);

