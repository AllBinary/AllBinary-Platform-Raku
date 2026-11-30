# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::tree::MutableTreeNode;
my $jci_CustomTreeNodeInterface;

role org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface does javax::swing::tree::MutableTreeNode {
}

class org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CustomTreeNodeInterface;
        $jci_CustomTreeNodeInterface = True;
    }
    
}


JR.register('org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface', org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface);
JR.register('org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface_jstatics', org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface_jstatics);
#jdeclare: getJPopupMenu_0

