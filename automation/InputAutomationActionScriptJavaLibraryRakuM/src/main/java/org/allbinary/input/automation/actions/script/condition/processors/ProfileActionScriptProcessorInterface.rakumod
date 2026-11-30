# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface;
need org::allbinary::data::tree::dom::DomNodeInterface;
need javax::swing::tree::MutableTreeNode;
need org::allbinary::input::automation::actions::script::ProfileActionScriptItemInterface;
my $jci_ProfileActionScriptProcessorInterface;

role org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface does org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface does org::allbinary::data::tree::dom::DomNodeInterface does javax::swing::tree::MutableTreeNode does org::allbinary::input::automation::actions::script::ProfileActionScriptItemInterface {
}

class org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ProfileActionScriptProcessorInterface;
        $jci_ProfileActionScriptProcessorInterface = True;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface', org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface_jstatics', org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface_jstatics);

