# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_InitGameProcessor;

class org::allbinary::game::displayable::canvas::InitGameProcessor is org::allbinary::canvas::Processor {
    has $.jf_gameCanvas is rw = Any;

    submethod TWEAK() { $jci_InitGameProcessor or org::allbinary::game::displayable::canvas::InitGameProcessor.jclinit; }

    method jclinit() {
        return if $jci_InitGameProcessor;
        $jci_InitGameProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_InitGameProcessor() {
        self;
    }
    method jinit_InitGameProcessor_1($gameCanvas is copy) {
        self.jinit_Processor_0();
        self.initFields_InitGameProcessor();
        $!jf_gameCanvas = $gameCanvas;
        self;
    }
    method process_0() {
        if (JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0().isInGame_0()) {
            $!jf_gameCanvas.setProcessGameProcessorInit_0();
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::InitGameProcessor', org::allbinary::game::displayable::canvas::InitGameProcessor);

