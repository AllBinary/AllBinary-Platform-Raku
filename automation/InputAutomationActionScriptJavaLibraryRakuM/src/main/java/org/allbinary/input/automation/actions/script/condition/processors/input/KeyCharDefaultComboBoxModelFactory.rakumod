# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_KeyCharDefaultComboBoxModelFactory;

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyCharDefaultComboBoxModelFactory is java::lang::Object {

    submethod TWEAK() { $jci_KeyCharDefaultComboBoxModelFactory or org::allbinary::input::automation::actions::script::condition::processors::input::KeyCharDefaultComboBoxModelFactory.jclinit; }

    method jclinit() {
        return if $jci_KeyCharDefaultComboBoxModelFactory;
        $jci_KeyCharDefaultComboBoxModelFactory = True;
    }

    method initFields_KeyCharDefaultComboBoxModelFactory() {
        self;
    }
    method jinit_KeyCharDefaultComboBoxModelFactory_0() {
        self.jinit_Object_0();
        self.initFields_KeyCharDefaultComboBoxModelFactory();
        self;
    }
    method getInstance_0() {
        $jci_KeyCharDefaultComboBoxModelFactory or org::allbinary::input::automation::actions::script::condition::processors::input::KeyCharDefaultComboBoxModelFactory.jclinit;
        my $defaultComboBoxModel = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_0();
        my $keyArray = JR.c('org::allbinary::input::KeySingletonFactory').getArray_0();
        {
            my $index = 0;
            loop (; ($index < $keyArray.elems); JR.inc('INT', $index, 1)) {
            my $nextKey = $keyArray[$index];
            my $keyStroke = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyStroke').getKeyStroke_2($nextKey.intValue_0(), 0);
            my $keyChar = JR.c('abbot::tester::KeyStrokeMap').getChar_1($keyStroke);
            $defaultComboBoxModel.addElement_1(JR.c('java::lang::Character').toString_1($keyChar));
        }
        }
        return $defaultComboBoxModel;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyCharDefaultComboBoxModelFactory', org::allbinary::input::automation::actions::script::condition::processors::input::KeyCharDefaultComboBoxModelFactory);

