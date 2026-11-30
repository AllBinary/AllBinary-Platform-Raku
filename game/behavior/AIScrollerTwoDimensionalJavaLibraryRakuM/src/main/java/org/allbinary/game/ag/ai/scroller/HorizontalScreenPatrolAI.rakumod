# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_HorizontalScreenPatrolAI;
my $jsf_HorizontalScreenPatrolAI__SOUND = Any;

class org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolAI is org::allbinary::game::ai::BasicAI {
    has $.jf_keyDirection is rw = 0;
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_firingX is rw = 0;
    has $.jf_firedIndex is rw = 0;
    has $.jf_MAX_FIRE is rw = 0;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_secondaryPlayerQueue is rw = Any;
    has $.jf_sound is rw = Any;

    submethod TWEAK() { $jci_HorizontalScreenPatrolAI or org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolAI.jclinit; }

    method jclinit() {
        return if $jci_HorizontalScreenPatrolAI;
        $jci_HorizontalScreenPatrolAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
        $jsf_HorizontalScreenPatrolAI__SOUND = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(433);
    }
    method jsget_SOUND() is rw { $jci_HorizontalScreenPatrolAI or org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolAI.jclinit; $jsf_HorizontalScreenPatrolAI__SOUND }

    method initFields_HorizontalScreenPatrolAI() {
        $!jf_keyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT;
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_firingX = $!jf_displayInfoSingleton.getLastHalfWidth_0();
        $!jf_firedIndex = 0;
        $!jf_MAX_FIRE = 28;
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(240);
        $!jf_secondaryPlayerQueue = JR.c('org::allbinary::media::audio::SecondaryPlayerQueueFactory').getInstance_0();
        self;
    }
    method jinit_HorizontalScreenPatrolAI_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_HorizontalScreenPatrolAI();
        $!jf_sound = $hashtable.get_1($jsf_HorizontalScreenPatrolAI__SOUND);
        if ((!($!jf_sound).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Sound Provided!!'));
        }
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        self.org::allbinary::game::ai::BasicAI::processKeyAI_1($!jf_keyDirection);
        if ($!jf_timeDelayHelper.isTimeTNT_0()) {
            my $layerInterface = self.getOwnerLayerInterface_0();
            my $currentOwnerLayerX = $layerInterface.getXP_0();
            if (($currentOwnerLayerX < JR.i32(-$layerInterface.getWidth_0()))) {
                my $y = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0().getAbsoluteNextIntAllowZero_1(50);
                $layerInterface.setPosition_3(JR.i32(JR.i32($!jf_displayInfoSingleton.getLastWidth_0() + $layerInterface.getWidth_0()) + 50), $y, $layerInterface.getZP_0());
                $!jf_firedIndex = 0;
                $!jf_firingX = JR.i32($!jf_displayInfoSingleton.getLastHalfWidth_0() + JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0().getNextInt_1($!jf_displayInfoSingleton.getLastHalfWidth_0()));
                $!jf_secondaryPlayerQueue.add_1($!jf_sound);
            }
            if ((($currentOwnerLayerX < $!jf_firingX) && ($currentOwnerLayerX > JR.i32(-$layerInterface.getWidth_0())))) {
                self.org::allbinary::game::ai::BasicAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1);
                my $gameLayerManager = $allBinaryLayerManager;
                my $FIRE = JR.shr((JR.i32($gameLayerManager.getGameInfo_0().getCurrentLevel_0() + 12)), 2);
                if (($FIRE > $!jf_MAX_FIRE)) {
                    $FIRE = $!jf_MAX_FIRE;
                }
                if (($!jf_firedIndex > $FIRE)) {
                    $!jf_firedIndex = 0;
                    $!jf_firingX = JR.c('java::lang::Integer').jsget_MIN_VALUE;
                }
                JR.inc('INT', $!jf_firedIndex, 1);
            }
        }
    }
    method nextDirection_0() {
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolAI', org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolAI);

