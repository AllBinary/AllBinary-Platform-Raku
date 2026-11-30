# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_StartIntermissionProcessor;

class org::allbinary::game::displayable::canvas::StartIntermissionProcessor is org::allbinary::canvas::Processor {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_gameCanvas is rw = Any;
    has $.jf_WAIT is rw = 0;

    submethod TWEAK() { $jci_StartIntermissionProcessor or org::allbinary::game::displayable::canvas::StartIntermissionProcessor.jclinit; }

    method jclinit() {
        return if $jci_StartIntermissionProcessor;
        $jci_StartIntermissionProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_StartIntermissionProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_WAIT = 5000;
        self;
    }
    method jinit_StartIntermissionProcessor_1($gameCanvas is copy) {
        self.jinit_Processor_0();
        self.initFields_StartIntermissionProcessor();
        $!jf_gameCanvas = $gameCanvas;
        self;
    }
    method process_0() {
        if ($!jf_gameCanvas.getStartIntermissionInterface_0().getTimeDelayHelper_0().isElapsedTNT_1($!jf_WAIT)) {
            $!jf_logUtil.putF_3('Intermission End', self, $!jf_commonStrings.jf_PROCESS);
            $!jf_gameCanvas.getStartIntermissionInterface_0().setEnabled_1(False);
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::StartIntermissionProcessor', org::allbinary::game::displayable::canvas::StartIntermissionProcessor);

