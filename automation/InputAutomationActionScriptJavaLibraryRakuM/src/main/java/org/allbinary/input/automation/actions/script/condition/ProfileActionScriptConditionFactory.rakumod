# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
my $jci_ProfileActionScriptConditionFactory;

class org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory is java::lang::Object {

    submethod TWEAK() { $jci_ProfileActionScriptConditionFactory or org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory.jclinit; }

    method jclinit() {
        return if $jci_ProfileActionScriptConditionFactory;
        $jci_ProfileActionScriptConditionFactory = True;
    }

    method initFields_ProfileActionScriptConditionFactory() {
        self;
    }
    method jinit_ProfileActionScriptConditionFactory_0() {
        self.jinit_Object_0();
        self.initFields_ProfileActionScriptConditionFactory();
        self;
    }
    method getInstance_1($node is copy) {
        $jci_ProfileActionScriptConditionFactory or org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory.jclinit;
        my $profileActionScriptConditionInterface = Any;
        if (((JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData').jsget_NAME, $node.getChildNodes_0())).defined)) {
            $profileActionScriptConditionInterface = JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition').new.jinit_ColorAtActionScriptCondition_1($node);
        } elsif (((JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData').jsget_NAME, $node.getChildNodes_0())).defined)) {
            $profileActionScriptConditionInterface = JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition').new.jinit_TimeIntervalActionScriptCondition_1($node);
        } elsif (((JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData').jsget_NAME, $node.getChildNodes_0())).defined)) {
            $profileActionScriptConditionInterface = JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition').new.jinit_AlwaysActionScriptCondition_1($node);
        }
        return $profileActionScriptConditionInterface;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory', org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory);

