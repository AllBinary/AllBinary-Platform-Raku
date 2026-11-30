# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationTypeDefaultComboBoxModelFactory;

class org::allbinary::input::automation::actions::script::condition::processors::input::InputAutomationTypeDefaultComboBoxModelFactory is java::lang::Object {

    submethod TWEAK() { $jci_InputAutomationTypeDefaultComboBoxModelFactory or org::allbinary::input::automation::actions::script::condition::processors::input::InputAutomationTypeDefaultComboBoxModelFactory.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationTypeDefaultComboBoxModelFactory;
        $jci_InputAutomationTypeDefaultComboBoxModelFactory = True;
    }

    method initFields_InputAutomationTypeDefaultComboBoxModelFactory() {
        self;
    }
    method jinit_InputAutomationTypeDefaultComboBoxModelFactory_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationTypeDefaultComboBoxModelFactory();
        self;
    }
    method getInstance_0() {
        $jci_InputAutomationTypeDefaultComboBoxModelFactory or org::allbinary::input::automation::actions::script::condition::processors::input::InputAutomationTypeDefaultComboBoxModelFactory.jclinit;
        my $defaultComboBoxModel = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_0();
        my $set = JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().get_0().keySet_0();
        my $nameArray = $set.toArray_0();
        my $size = $nameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $defaultComboBoxModel.addElement_1($nameArray[$index]);
        }
        }
        return $defaultComboBoxModel;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::InputAutomationTypeDefaultComboBoxModelFactory', org::allbinary::input::automation::actions::script::condition::processors::input::InputAutomationTypeDefaultComboBoxModelFactory);

