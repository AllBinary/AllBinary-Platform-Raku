# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_TimedFireAI;
my $jsf_TimedFireAI__TIME = Any;

class org::allbinary::game::ag::ai::scroller::TimedFireAI is org::allbinary::game::ai::BasicAI {
    has $.jf_maxFireDelayTimeHelper is rw = Any;
    has $.jf_delay is rw = 0;

    submethod TWEAK() { $jci_TimedFireAI or org::allbinary::game::ag::ai::scroller::TimedFireAI.jclinit; }

    method jclinit() {
        return if $jci_TimedFireAI;
        $jci_TimedFireAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
        $jsf_TimedFireAI__TIME = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(1);
    }
    method jsget_TIME() is rw { $jci_TimedFireAI or org::allbinary::game::ag::ai::scroller::TimedFireAI.jclinit; $jsf_TimedFireAI__TIME }

    method initFields_TimedFireAI() {
        $!jf_maxFireDelayTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        self;
    }
    method jinit_TimedFireAI_3($delay is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_TimedFireAI();
        $!jf_delay = $delay;
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        my $timeFiredInterface = self.getOwnerLayerInterface_0();
        if (($!jf_maxFireDelayTimeHelper.isTime_1(JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0().jf_startTime) && (JR.arith('PLUS', $timeFiredInterface.getLastFireTime_0(), $!jf_maxFireDelayTimeHelper.jf_delay) < $!jf_maxFireDelayTimeHelper.getStartTime_0()))) {
            self.org::allbinary::game::ai::BasicAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1);
            $!jf_maxFireDelayTimeHelper.jf_delay = $!jf_delay;
        }
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::TimedFireAI', org::allbinary::game::ag::ai::scroller::TimedFireAI);

