# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputProcessor;

class org::allbinary::game::input::InputProcessor is java::lang::Object {
    has $.jf_gameInputStrings is rw = Any;

    submethod TWEAK() { $jci_InputProcessor or org::allbinary::game::input::InputProcessor.jclinit; }

    method jclinit() {
        return if $jci_InputProcessor;
        $jci_InputProcessor = True;
    }

    method initFields_InputProcessor() {
        $!jf_gameInputStrings = JR.c('org::allbinary::game::input::GameInputStrings').getInstance_0();
        self;
    }

    method jinit_InputProcessor_0() {
        self.jinit_Object_0();
        self.initFields_InputProcessor();
        self;
    }
    method keyPressedByDevice_2($keyCode is copy, $deviceId is copy) {
    }
    method keyReleasedByDevice_3($canvas is copy, $keyCode is copy, $deviceId is copy) {
    }
}


JR.register('org::allbinary::game::input::InputProcessor', org::allbinary::game::input::InputProcessor);

