# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::ai::scroller::BasePatrolAI;
need org::allbinary::game::tracking::TrackingEventListenerInterface;
my $jci_PacePatrolAI;

class org::allbinary::game::ag::ai::scroller::PacePatrolAI is org::allbinary::game::ag::ai::scroller::BasePatrolAI does org::allbinary::game::tracking::TrackingEventListenerInterface {
    has $.jf_trackingList is rw = Any;
    has $.jf_firingDistance is rw = 0;
    has $.jf_isFollowLimitedByTerrain is rw = False;

    submethod TWEAK() { $jci_PacePatrolAI or org::allbinary::game::ag::ai::scroller::PacePatrolAI.jclinit; }

    method jclinit() {
        return if $jci_PacePatrolAI;
        $jci_PacePatrolAI = True;
        org::allbinary::game::ag::ai::scroller::BasePatrolAI.jclinit;
    }

    method initFields_PacePatrolAI() {
        $!jf_isFollowLimitedByTerrain = False;
        self;
    }
    method jinit_PacePatrolAI_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasePatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
        self.initFields_PacePatrolAI();
        JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().addListenerInterface_1(self);
        $!jf_trackingList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        self.update_0();
        my $direction = self.setFiringDirectionForTargetIfInRange_0();
        my $directionFactory = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0();
        if ((JR.same($direction, $directionFactory.jf_LEFT))) {
            if (((!JR.same(self.jf_lastKeyDirection, self.jf_keyDirection)) || (!$!jf_isFollowLimitedByTerrain))) {
                self.org::allbinary::game::ag::ai::scroller::BasePatrolAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT);
            }
            self.jf_keyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT;
            self.jf_lastKeyDirection = self.jf_keyDirection;
            self.jf_xTotalDistance = 0;
            self.org::allbinary::game::ag::ai::scroller::BasePatrolAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1);
        } elsif ((JR.same($direction, $directionFactory.jf_RIGHT))) {
            if (((!JR.same(self.jf_lastKeyDirection, self.jf_keyDirection)) || (!$!jf_isFollowLimitedByTerrain))) {
                self.org::allbinary::game::ag::ai::scroller::BasePatrolAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT);
            }
            self.jf_keyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT;
            self.jf_lastKeyDirection = self.jf_keyDirection;
            self.jf_xTotalDistance = 0;
            self.org::allbinary::game::ag::ai::scroller::BasePatrolAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1);
        } else {
            self.org::allbinary::game::ag::ai::scroller::BasePatrolAI::processKeyAI_1(self.jf_keyDirection);
        }
    }
    method setFiringDirectionForTargetIfInRange_0() {
        my $directionFactory = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0();
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        my $direction = $directionFactory.jf_NOT_BORDERED_WITH;
        my $lastTrackingEvent = Any;
        my $lastTrackingLayerInterface = Any;
        my $directionCompositeInterface = Any;
        my $size = $!jf_trackingList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $lastTrackingEvent = $!jf_trackingList.get_1(0);
            $lastTrackingLayerInterface = $lastTrackingEvent.getLayerInterface_0();
            my $x = $lastTrackingLayerInterface.getXP_0();
            my $y = $lastTrackingLayerInterface.getYP_0();
            my $yDistance = JR.i32(JR.i32($ownerLayerInterface.getYP_0() - $y) - $ownerLayerInterface.getHeight_0());
            my $xDistance = JR.i32(JR.i32($ownerLayerInterface.getXP_0() - $x) - $ownerLayerInterface.getWidth_0());
            my $absXDistance = JR.c('java::lang::Math').abs_1($xDistance);
            my $absYDistance = JR.c('java::lang::Math').abs_1($yDistance);
            if (($absYDistance <= 100)) {
                if (($absXDistance < JR.idiv(self.getFiringDistance_0(), 2))) {
                    $directionCompositeInterface = self.getOwnerLayerInterface_0();
                    if ((($xDistance < 0) && (JR.same($directionCompositeInterface.getDirection_0(), $directionFactory.jf_RIGHT)))) {
                        $direction = $directionFactory.jf_RIGHT;
                    } elsif ((($xDistance > 0) && (JR.same($directionCompositeInterface.getDirection_0(), $directionFactory.jf_LEFT)))) {
                        $direction = $directionFactory.jf_LEFT;
                    }
                }
            }
        }
        }
        return $direction;
    }
    method disable_0() {
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onMovement_1($trackingEvent is copy) {
        $!jf_trackingList.clear_0();
        $!jf_trackingList.add_1($trackingEvent);
    }
    method getFiringDistance_0() {
        return $!jf_firingDistance;
    }
    method setFiringDistance_1($firingDistance is copy) {
        $!jf_firingDistance = $firingDistance;
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::PacePatrolAI', org::allbinary::game::ag::ai::scroller::PacePatrolAI);

