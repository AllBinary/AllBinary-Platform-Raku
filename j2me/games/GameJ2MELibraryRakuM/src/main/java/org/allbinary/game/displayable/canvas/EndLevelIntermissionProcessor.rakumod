# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_EndLevelIntermissionProcessor;

class org::allbinary::game::displayable::canvas::EndLevelIntermissionProcessor is org::allbinary::canvas::Processor {
    has $.jf_gameCanvas is rw = Any;

    submethod TWEAK() { $jci_EndLevelIntermissionProcessor or org::allbinary::game::displayable::canvas::EndLevelIntermissionProcessor.jclinit; }

    method jclinit() {
        return if $jci_EndLevelIntermissionProcessor;
        $jci_EndLevelIntermissionProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_EndLevelIntermissionProcessor() {
        self;
    }
    method jinit_EndLevelIntermissionProcessor_1($gameCanvas is copy) {
        self.jinit_Processor_0();
        self.initFields_EndLevelIntermissionProcessor();
        $!jf_gameCanvas = $gameCanvas;
        self;
    }
    method process_0() {
        $!jf_gameCanvas.processEndLevelIntermissionGameState_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::EndLevelIntermissionProcessor', org::allbinary::game::displayable::canvas::EndLevelIntermissionProcessor);

