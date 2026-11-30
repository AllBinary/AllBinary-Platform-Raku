# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::ProfileActionScriptItem;
need org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface;
my $jci_BasicProfileActionScriptProcessor;

class org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor is org::allbinary::input::automation::actions::script::ProfileActionScriptItem does org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface {

    submethod TWEAK() { $jci_BasicProfileActionScriptProcessor or org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor.jclinit; }

    method jclinit() {
        return if $jci_BasicProfileActionScriptProcessor;
        $jci_BasicProfileActionScriptProcessor = True;
        org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit;
    }

    method initFields_BasicProfileActionScriptProcessor() {
        self;
    }
    method jinit_BasicProfileActionScriptProcessor_2($label is copy, $node is copy) {
        self.jinit_ProfileActionScriptItem_2($label, $node);
        self.initFields_BasicProfileActionScriptProcessor();
        self;
    }
    method jinit_BasicProfileActionScriptProcessor_1($label is copy) {
        self.jinit_ProfileActionScriptItem_1($label);
        self.initFields_BasicProfileActionScriptProcessor();
        self;
    }
    method actionPerformed_1($actionEvent is copy) {
        self.org::allbinary::input::automation::actions::script::ProfileActionScriptItem::actionPerformed_1($actionEvent);
        if (($actionEvent.getActionCommand_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_DELETE) == 0)) {
            if (JR.instanceOf(self.getParent_0(), JR.c('org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface'))) {
                my $profileActionScriptConditionInterface = self.getParent_0();
                $profileActionScriptConditionInterface.removeProcessor_1(self);
                JR.c('org::allbinary::input::automation::actions::script::JTreeInterfaceFactory').getInstance_0().getJTreeInterface_0().updateJTree_0();
            }
        }
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData').jsget_NAME);
        return $node;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor', org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor);

