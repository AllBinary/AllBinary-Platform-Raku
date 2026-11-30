# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_ProfileActionScriptInputFactory;

class org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputFactory is java::lang::Object {

    submethod TWEAK() { $jci_ProfileActionScriptInputFactory or org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputFactory.jclinit; }

    method jclinit() {
        return if $jci_ProfileActionScriptInputFactory;
        $jci_ProfileActionScriptInputFactory = True;
    }

    method initFields_ProfileActionScriptInputFactory() {
        self;
    }
    method jinit_ProfileActionScriptInputFactory_0() {
        self.jinit_Object_0();
        self.initFields_ProfileActionScriptInputFactory();
        self;
    }
    method getInstance_1($node is copy) {
        $jci_ProfileActionScriptInputFactory or org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputFactory.jclinit;
        my $profileActionScriptInputInterface = Any;
        if (((JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_NAME, $node.getChildNodes_0())).defined)) {
            $profileActionScriptInputInterface = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput').new.jinit_KeyboardActionScriptInput_1($node);
        } elsif (((JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_NAME, $node.getChildNodes_0())).defined)) {
            $profileActionScriptInputInterface = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput').new.jinit_MouseActionScriptInput_1($node);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Such ActionScript Input'));
        }
        return $profileActionScriptInputInterface;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputFactory', org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputFactory);

