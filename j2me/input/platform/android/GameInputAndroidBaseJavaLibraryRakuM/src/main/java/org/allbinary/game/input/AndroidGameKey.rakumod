# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::Input;
my $jci_AndroidGameKey;

class org::allbinary::game::input::AndroidGameKey is org::allbinary::game::input::Input {

    submethod TWEAK() { $jci_AndroidGameKey or org::allbinary::game::input::AndroidGameKey.jclinit; }

    method jclinit() {
        return if $jci_AndroidGameKey;
        $jci_AndroidGameKey = True;
        org::allbinary::game::input::Input.jclinit;
    }

    method initFields_AndroidGameKey() {
        self;
    }
    method jinit_AndroidGameKey_2($keyCode is copy, $name is copy) {
        self.jinit_Input_2($keyCode, $name);
        self.initFields_AndroidGameKey();
        my $inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
        $inputFactory.jf_inputIntegerArray[self.getId_0()] = self;
        self;
    }
    method toString_0() {
        return (JR.s('AndroidGameKey: ') ~ JR.s(self.org::allbinary::game::input::Input::toString_0()));
    }
    method getString_1($keyCode is copy) {
        $jci_AndroidGameKey or org::allbinary::game::input::AndroidGameKey.jclinit;
        my $input = JR.c('org::allbinary::game::input::InputFactory').getInstance_0().getInstanceById_1($keyCode);
        if ((($input).defined)) {
            return $input.getName_0();
        } else {
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        }
    }
}


JR.register('org::allbinary::game::input::AndroidGameKey', org::allbinary::game::input::AndroidGameKey);

