# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PlayerGameInput;
my $jci_NoPlayerGameInput;
my $jsf_NoPlayerGameInput__SINGLETON = Any;

class org::allbinary::game::input::NoPlayerGameInput is org::allbinary::game::input::PlayerGameInput {

    submethod TWEAK() { $jci_NoPlayerGameInput or org::allbinary::game::input::NoPlayerGameInput.jclinit; }

    method jclinit() {
        return if $jci_NoPlayerGameInput;
        $jci_NoPlayerGameInput = True;
        org::allbinary::game::input::PlayerGameInput.jclinit;
        $jsf_NoPlayerGameInput__SINGLETON = JR.c('org::allbinary::game::input::NoPlayerGameInput').new.jinit_NoPlayerGameInput_0();
    }
    method jsget_SINGLETON() is rw { $jci_NoPlayerGameInput or org::allbinary::game::input::NoPlayerGameInput.jclinit; $jsf_NoPlayerGameInput__SINGLETON }

    method initFields_NoPlayerGameInput() {
        self;
    }
    method getInstance_0() {
        $jci_NoPlayerGameInput or org::allbinary::game::input::NoPlayerGameInput.jclinit;
        return $jsf_NoPlayerGameInput__SINGLETON;
    }
    method jinit_NoPlayerGameInput_0() {
        self.jinit_PlayerGameInput_3(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.i32(-1));
        self.initFields_NoPlayerGameInput();
        self;
    }
    method onDownGameKeyEvent_1($gameKeyEvent is copy) {
    }
    method onUpGameKeyEvent_1($gameKeyEvent is copy) {
    }
}


JR.register('org::allbinary::game::input::NoPlayerGameInput', org::allbinary::game::input::NoPlayerGameInput);

