# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicProfileActionScriptInputNode;

class org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInputNode is java::lang::Object {

    submethod TWEAK() { $jci_BasicProfileActionScriptInputNode or org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInputNode.jclinit; }

    method jclinit() {
        return if $jci_BasicProfileActionScriptInputNode;
        $jci_BasicProfileActionScriptInputNode = True;
    }

    method initFields_BasicProfileActionScriptInputNode() {
        self;
    }
    method jinit_BasicProfileActionScriptInputNode_1($node is copy) {
        self.jinit_Object_0();
        self.initFields_BasicProfileActionScriptInputNode();
        my $actionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData').jsget_NAME, $node.getChildNodes_0());
        self;
    }
    method jinit_BasicProfileActionScriptInputNode_0() {
        self.jinit_Object_0();
        self.initFields_BasicProfileActionScriptInputNode();
        self;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData').jsget_NAME);
        return $node;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInputNode', org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInputNode);

