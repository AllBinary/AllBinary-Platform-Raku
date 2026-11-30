# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
use v6.d;
need JR;
need java::lang::Object;
my $jci_ProfileActionScriptOutputFactory;

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputFactory is java::lang::Object {

    submethod TWEAK() { $jci_ProfileActionScriptOutputFactory or org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputFactory.jclinit; }

    method jclinit() {
        return if $jci_ProfileActionScriptOutputFactory;
        $jci_ProfileActionScriptOutputFactory = True;
    }

    method initFields_ProfileActionScriptOutputFactory() {
        self;
    }
    method jinit_ProfileActionScriptOutputFactory_0() {
        self.jinit_Object_0();
        self.initFields_ProfileActionScriptOutputFactory();
        self;
    }
    method getInstance_1($node is copy) {
        $jci_ProfileActionScriptOutputFactory or org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputFactory.jclinit;
        my $profileActionScriptOutputInterface = Any;
        if (((JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData').jsget_NAME, $node.getChildNodes_0())).defined)) {
            $profileActionScriptOutputInterface = JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutput').new.jinit_ImageActionScriptOutput_1($node);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Such ActionScript Output'));
        }
        return $profileActionScriptOutputInterface;
    }
}


JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputFactory', org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputFactory);

