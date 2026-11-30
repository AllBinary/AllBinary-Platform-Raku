# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::Input;
my $jci_PCGameKey;

class org::allbinary::game::input::PCGameKey is org::allbinary::game::input::Input {

    submethod TWEAK() { $jci_PCGameKey or org::allbinary::game::input::PCGameKey.jclinit; }

    method jclinit() {
        return if $jci_PCGameKey;
        $jci_PCGameKey = True;
        org::allbinary::game::input::Input.jclinit;
    }

    method initFields_PCGameKey() {
        self;
    }
    method jinit_PCGameKey_2($keyCode is copy, $name is copy) {
        self.jinit_Input_2($keyCode, $name);
        self.initFields_PCGameKey();
        my $id = self.getId_0();
        if (($id >= 0)) {
            JR.c('org::allbinary::game::input::InputFactory').getInstance_0().add_2($id, self);
        }
        self;
    }
    method toString_0() {
        return (JR.s('PCGameKey: ') ~ JR.s(self.org::allbinary::game::input::Input::toString_0()));
    }
    method getString_1($keyCode is copy) {
        $jci_PCGameKey or org::allbinary::game::input::PCGameKey.jclinit;
        my $input = JR.c('org::allbinary::game::input::InputFactory').getInstance_0().getInstanceById_1($keyCode);
        if ((($input).defined)) {
            return $input.getName_0();
        } else {
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        }
    }
}


JR.register('org::allbinary::game::input::PCGameKey', org::allbinary::game::input::PCGameKey);

