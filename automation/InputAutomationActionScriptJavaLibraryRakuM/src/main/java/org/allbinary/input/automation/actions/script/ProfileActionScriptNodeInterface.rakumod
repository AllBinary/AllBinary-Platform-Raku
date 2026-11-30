# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
need javax::swing::tree::MutableTreeNode;
my $jci_ProfileActionScriptNodeInterface;

role org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface does org::allbinary::data::tree::dom::DomNodeInterface does javax::swing::tree::MutableTreeNode {
}

class org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ProfileActionScriptNodeInterface;
        $jci_ProfileActionScriptNodeInterface = True;
    }
    
    
}


JR.register('org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface', org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface);
JR.register('org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface_jstatics', org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface_jstatics);
#jdeclare: addCondition_1 removeCondition_1

