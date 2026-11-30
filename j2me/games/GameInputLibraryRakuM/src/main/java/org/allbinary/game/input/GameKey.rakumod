# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::Input;
my $jci_GameKey;
my $jsf_GameKey__NULL_GAME_KEY = Any;

class org::allbinary::game::input::GameKey is org::allbinary::game::input::Input {

    submethod TWEAK() { $jci_GameKey or org::allbinary::game::input::GameKey.jclinit; }

    method jclinit() {
        return if $jci_GameKey;
        $jci_GameKey = True;
        org::allbinary::game::input::Input.jclinit;
        $jsf_GameKey__NULL_GAME_KEY = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.i32(-1), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING);
    }
    method jsget_NULL_GAME_KEY() is rw { $jci_GameKey or org::allbinary::game::input::GameKey.jclinit; $jsf_GameKey__NULL_GAME_KEY }

    method initFields_GameKey() {
        self;
    }
    method jinit_GameKey_2($key is copy, $name is copy) {
        self.jinit_Input_2($key, $name);
        self.initFields_GameKey();
        self;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('GameKey ').append_1(self.org::allbinary::game::input::Input::toString_0()).toString_0();
    }
}


JR.register('org::allbinary::game::input::GameKey', org::allbinary::game::input::GameKey);

