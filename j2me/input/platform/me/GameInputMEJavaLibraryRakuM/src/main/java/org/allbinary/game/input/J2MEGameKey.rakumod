# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::Input;
my $jci_J2MEGameKey;

class org::allbinary::game::input::J2MEGameKey is org::allbinary::game::input::Input {

    submethod TWEAK() { $jci_J2MEGameKey or org::allbinary::game::input::J2MEGameKey.jclinit; }

    method jclinit() {
        return if $jci_J2MEGameKey;
        $jci_J2MEGameKey = True;
        org::allbinary::game::input::Input.jclinit;
    }

    method initFields_J2MEGameKey() {
        self;
    }
    method jinit_J2MEGameKey_2($key is copy, $keyName is copy) {
        self.jinit_Input_2($key, $keyName);
        self.initFields_J2MEGameKey();
        my $id = self.getId_0();
        if (($id >= 0)) {
            my $inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
            $inputFactory.add_2($id, self);
        }
        self;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('J2MEGameKey: ').append_1(self.org::allbinary::game::input::Input::toString_0()).toString_0();
    }
    method getString_1($keyCode is copy) {
        $jci_J2MEGameKey or org::allbinary::game::input::J2MEGameKey.jclinit;
        my $input = JR.c('org::allbinary::game::input::InputFactory').getInstance_0().getInstanceById_1($keyCode);
        if ((($input).defined)) {
            return $input.getName_0();
        } else {
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        }
    }
}


JR.register('org::allbinary::game::input::J2MEGameKey', org::allbinary::game::input::J2MEGameKey);

