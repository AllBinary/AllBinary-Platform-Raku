# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicProfileActionScriptProcessorNode;

class org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessorNode is java::lang::Object {

    submethod TWEAK() { $jci_BasicProfileActionScriptProcessorNode or org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessorNode.jclinit; }

    method jclinit() {
        return if $jci_BasicProfileActionScriptProcessorNode;
        $jci_BasicProfileActionScriptProcessorNode = True;
    }

    method initFields_BasicProfileActionScriptProcessorNode() {
        self;
    }
    method jinit_BasicProfileActionScriptProcessorNode_1($node is copy) {
        self.jinit_Object_0();
        self.initFields_BasicProfileActionScriptProcessorNode();
        my $actionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData').jsget_NAME, $node.getChildNodes_0());
        self;
    }
    method jinit_BasicProfileActionScriptProcessorNode_0() {
        self.jinit_Object_0();
        self.initFields_BasicProfileActionScriptProcessorNode();
        self;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData').jsget_NAME);
        return $node;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessorNode', org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessorNode);

