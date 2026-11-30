# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::GameInputProcessor;
my $jci_ScrollMapGameInputProcessor;

class org::allbinary::game::input::ScrollMapGameInputProcessor is org::allbinary::game::input::GameInputProcessor {
    has $.jf_scrollMapPlayerGameInput is rw = Any;

    submethod TWEAK() { $jci_ScrollMapGameInputProcessor or org::allbinary::game::input::ScrollMapGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_ScrollMapGameInputProcessor;
        $jci_ScrollMapGameInputProcessor = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_ScrollMapGameInputProcessor() {
        self;
    }
    method jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput is copy) {
        self.jinit_GameInputProcessor_0();
        self.initFields_ScrollMapGameInputProcessor();
        $!jf_scrollMapPlayerGameInput = $scrollMapPlayerGameInput;
        self;
    }
}


JR.register('org::allbinary::game::input::ScrollMapGameInputProcessor', org::allbinary::game::input::ScrollMapGameInputProcessor);

