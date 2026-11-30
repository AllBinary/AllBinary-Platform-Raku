# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicProfileActionScriptOutputNode;

class org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutputNode is java::lang::Object {

    submethod TWEAK() { $jci_BasicProfileActionScriptOutputNode or org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutputNode.jclinit; }

    method jclinit() {
        return if $jci_BasicProfileActionScriptOutputNode;
        $jci_BasicProfileActionScriptOutputNode = True;
    }

    method initFields_BasicProfileActionScriptOutputNode() {
        self;
    }
    method jinit_BasicProfileActionScriptOutputNode_1($node is copy) {
        self.jinit_Object_0();
        self.initFields_BasicProfileActionScriptOutputNode();
        my $actionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData').jsget_NAME, $node.getChildNodes_0());
        self;
    }
    method jinit_BasicProfileActionScriptOutputNode_0() {
        self.jinit_Object_0();
        self.initFields_BasicProfileActionScriptOutputNode();
        self;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData').jsget_NAME);
        return $node;
    }
}


JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutputNode', org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutputNode);

