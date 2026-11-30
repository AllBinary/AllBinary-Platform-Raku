# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_KeyNameDefaultComboBoxModelFactory;

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyNameDefaultComboBoxModelFactory is java::lang::Object {

    submethod TWEAK() { $jci_KeyNameDefaultComboBoxModelFactory or org::allbinary::input::automation::actions::script::condition::processors::input::KeyNameDefaultComboBoxModelFactory.jclinit; }

    method jclinit() {
        return if $jci_KeyNameDefaultComboBoxModelFactory;
        $jci_KeyNameDefaultComboBoxModelFactory = True;
    }

    method initFields_KeyNameDefaultComboBoxModelFactory() {
        self;
    }
    method jinit_KeyNameDefaultComboBoxModelFactory_0() {
        self.jinit_Object_0();
        self.initFields_KeyNameDefaultComboBoxModelFactory();
        self;
    }
    method getInstance_0() {
        $jci_KeyNameDefaultComboBoxModelFactory or org::allbinary::input::automation::actions::script::condition::processors::input::KeyNameDefaultComboBoxModelFactory.jclinit;
        my $defaultComboBoxModel = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_0();
        my $keyArray = JR.c('org::allbinary::input::KeySingletonFactory').getArray_0();
        {
            my $index = 0;
            loop (; ($index < $keyArray.elems); JR.inc('INT', $index, 1)) {
            my $keyAsString = JR.c('java::awt::event::KeyEvent').getKeyText_1($keyArray[$index]);
            $defaultComboBoxModel.addElement_1($keyAsString);
        }
        }
        return $defaultComboBoxModel;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyNameDefaultComboBoxModelFactory', org::allbinary::input::automation::actions::script::condition::processors::input::KeyNameDefaultComboBoxModelFactory);

