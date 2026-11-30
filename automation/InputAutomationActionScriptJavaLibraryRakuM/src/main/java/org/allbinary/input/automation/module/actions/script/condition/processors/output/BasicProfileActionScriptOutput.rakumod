# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor;
need org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputInterface;
my $jci_BasicProfileActionScriptOutput;

class org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutput is org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor does org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputInterface {

    submethod TWEAK() { $jci_BasicProfileActionScriptOutput or org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutput.jclinit; }

    method jclinit() {
        return if $jci_BasicProfileActionScriptOutput;
        $jci_BasicProfileActionScriptOutput = True;
        org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor.jclinit;
    }

    method initFields_BasicProfileActionScriptOutput() {
        self;
    }
    method jinit_BasicProfileActionScriptOutput_2($label is copy, $node is copy) {
        self.jinit_BasicProfileActionScriptProcessor_2($label, $node);
        self.initFields_BasicProfileActionScriptOutput();
        self;
    }
    method jinit_BasicProfileActionScriptOutput_1($label is copy) {
        self.jinit_BasicProfileActionScriptProcessor_1($label);
        self.initFields_BasicProfileActionScriptOutput();
        self;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData').jsget_NAME);
        return $node;
    }
}


JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutput', org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutput);

