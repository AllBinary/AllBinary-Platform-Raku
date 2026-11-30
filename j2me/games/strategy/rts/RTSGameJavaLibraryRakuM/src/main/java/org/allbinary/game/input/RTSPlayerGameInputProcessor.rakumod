# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::GameInputProcessor;
my $jci_RTSPlayerGameInputProcessor;

class org::allbinary::game::input::RTSPlayerGameInputProcessor is org::allbinary::game::input::GameInputProcessor {
    has $.jf_rtsPlayerGameInput is rw = Any;

    submethod TWEAK() { $jci_RTSPlayerGameInputProcessor or org::allbinary::game::input::RTSPlayerGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_RTSPlayerGameInputProcessor;
        $jci_RTSPlayerGameInputProcessor = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_RTSPlayerGameInputProcessor() {
        self;
    }
    method jinit_RTSPlayerGameInputProcessor_1($rtsPlayerGameInput is copy) {
        self.jinit_GameInputProcessor_0();
        self.initFields_RTSPlayerGameInputProcessor();
        $!jf_rtsPlayerGameInput = $rtsPlayerGameInput;
        self;
    }
}


JR.register('org::allbinary::game::input::RTSPlayerGameInputProcessor', org::allbinary::game::input::RTSPlayerGameInputProcessor);

