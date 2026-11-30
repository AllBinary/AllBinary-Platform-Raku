# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_GameProcessor;

class org::allbinary::game::displayable::canvas::GameProcessor is org::allbinary::canvas::Processor {
    has $.jf_gameCanvas is rw = Any;

    submethod TWEAK() { $jci_GameProcessor or org::allbinary::game::displayable::canvas::GameProcessor.jclinit; }

    method jclinit() {
        return if $jci_GameProcessor;
        $jci_GameProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_GameProcessor() {
        self;
    }
    method jinit_GameProcessor_1($gameCanvas is copy) {
        self.jinit_Processor_0();
        self.initFields_GameProcessor();
        $!jf_gameCanvas = $gameCanvas;
        self;
    }
    method process_0() {
        $!jf_gameCanvas.processPlayingGame_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameProcessor', org::allbinary::game::displayable::canvas::GameProcessor);

