# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
need org::allbinary::game::tracking::TrackingEventListenerInterface;
need org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface;
my $jci_DiveAndDirectionalTrackingAI;

class org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAI is org::allbinary::game::ai::BasicAI does org::allbinary::game::tracking::TrackingEventListenerInterface does org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface {
    has $.jf_mathUtil is rw = Any;
    has $.jf_directionFactory is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_directionalInterface is rw = Any;
    has $.jf_velocityInterface is rw = Any;
    has $.jf_directionToKeyMap is rw = Any;
    has $.jf_initialDropped is rw = False;
    has $.jf_diveP is rw = False;
    has $.jf_directionOfTarget is rw = Any;
    has $.jf_MIN_DISTANCE is rw = 0;
    has $.jf_lastTrackingLayerInterface is rw = Any;
    has $.jf_artificialIntelligenceInterface is rw = Any;
    has $.jf_aiVistor is rw = Any;
    has $.jf_lastDirection is rw = Any;

    submethod TWEAK() { $jci_DiveAndDirectionalTrackingAI or org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAI.jclinit; }

    method jclinit() {
        return if $jci_DiveAndDirectionalTrackingAI;
        $jci_DiveAndDirectionalTrackingAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_DiveAndDirectionalTrackingAI() {
        $!jf_mathUtil = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0();
        $!jf_directionFactory = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0();
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(500);
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_directionToKeyMap = [JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT, JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN, JR.c('javax::microedition::lcdui::Canvas').jsget_UP, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT,];
        $!jf_directionOfTarget = JR.c('org::allbinary::direction::Direction').getInstance_1(0);
        $!jf_MIN_DISTANCE = 40;
        $!jf_lastTrackingLayerInterface = JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
        $!jf_lastDirection = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_NO_DIRECTION;
        self;
    }
    method jinit_DiveAndDirectionalTrackingAI_4($ownerLayerInterface is copy, $artificialIntelligenceInterface is copy, $gameInput is copy, $visitor is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_DiveAndDirectionalTrackingAI();
        $!jf_aiVistor = $visitor;
        $!jf_artificialIntelligenceInterface = $artificialIntelligenceInterface;
        my $directionalCompositeInterface = self.getOwnerLayerInterface_0();
        $!jf_directionalInterface = $directionalCompositeInterface.getDirectionalInterface_0();
        my $velocityInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
        $!jf_velocityInterface = $velocityInterfaceCompositeInterface.getVelocityProperties_0();
        JR.c('org::allbinary::game::combat::destroy::event::DestroyedEventHandler').getInstance_0().addListenerInterface_1(self);
        self.init_0();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        if (self.isBeyondTarget_0()) {
            self.init_0();
            $!jf_velocityInterface.zero_0();
        }
        if ((!$!jf_diveP)) {
            self.target_1($allBinaryLayerManager);
        } else {
            self.dive_0();
            self.attack_0();
        }
        $!jf_list.clear_0();
    }
    method init_0() {
        $!jf_diveP = False;
        $!jf_directionOfTarget = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_NOT_BORDERED_WITH;
        JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().addListenerInterface_1(self);
    }
    method target_1($allBinaryLayerManager is copy) {
        if (($!jf_list.size_0() == 0)) {
            return;
        }
        my $lastTrackingEvent = $!jf_list.removeAt_1(0);
        $!jf_lastTrackingLayerInterface = $lastTrackingEvent.getLayerInterface_0();
        my $layerInterface = $!jf_lastTrackingLayerInterface;
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        my $groupArray = $layerInterface.getGroupInterface_0();
        my $ownerGroupArray = $ownerLayerInterface.getGroupInterface_0();
        if ((JR.same($groupArray, $ownerGroupArray))) {
            return;
        }
        my $x = $!jf_lastTrackingLayerInterface.getXP_0();
        my $y = $!jf_lastTrackingLayerInterface.getYP_0();
        my $yDistance = JR.i32(JR.i32($ownerLayerInterface.getYP_0() - $y) - $ownerLayerInterface.getHeight_0());
        my $xDistance = JR.i32(JR.i32($ownerLayerInterface.getXP_0() - $x) - $ownerLayerInterface.getWidth_0());
        my $directionFactory = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0();
        if (($!jf_mathUtil.abs_1($yDistance) > $!jf_mathUtil.abs_1($xDistance))) {
            if (($yDistance > $!jf_MIN_DISTANCE)) {
                $!jf_directionOfTarget = $directionFactory.jf_UP;
            } elsif (($yDistance < JR.i32(-$!jf_MIN_DISTANCE))) {
                $!jf_directionOfTarget = $directionFactory.jf_DOWN;
            }
        } else {
            if (($xDistance > $!jf_MIN_DISTANCE)) {
                $!jf_directionOfTarget = $directionFactory.jf_LEFT;
            } elsif (($xDistance < JR.i32(-$!jf_MIN_DISTANCE))) {
                $!jf_directionOfTarget = $directionFactory.jf_RIGHT;
            }
        }
        if (((!$!jf_initialDropped) && (!JR.same($!jf_directionOfTarget, $directionFactory.jf_NOT_BORDERED_WITH)))) {
            self.drop_0();
        }
        if ($!jf_initialDropped) {
            if (((JR.same($!jf_directionOfTarget, $directionFactory.jf_UP)) || (JR.same($!jf_directionOfTarget, $directionFactory.jf_DOWN)))) {
                self.verticalTargeting_1($x);
            } elsif (((JR.same($!jf_directionOfTarget, $directionFactory.jf_LEFT)) || (JR.same($!jf_directionOfTarget, $directionFactory.jf_RIGHT)))) {
                self.horizontalTargeting_1($y);
            } else {
                $!jf_artificialIntelligenceInterface.processAI_1($allBinaryLayerManager);
            }
        }
    }
    method verticalTargeting_1($x is copy) {
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        if (($ownerLayerInterface.getXP_0() < $x)) {
            self.moveRight_0();
        }
        if (($ownerLayerInterface.getXP_0() > $x)) {
            self.moveLeft_0();
        }
        if ((($ownerLayerInterface.getXP_0() > JR.i32($x - 3)) && ($ownerLayerInterface.getXP_0() < JR.i32($x + 3)))) {
            self.setDive_0();
        }
    }
    method horizontalTargeting_1($y is copy) {
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        if (($ownerLayerInterface.getYP_0() < $y)) {
            self.moveDown_0();
        }
        if (($ownerLayerInterface.getYP_0() > $y)) {
            self.moveUp_0();
        }
        if ((($ownerLayerInterface.getYP_0() > JR.i32($y - 3)) && ($ownerLayerInterface.getYP_0() < JR.i32($y + 3)))) {
            self.setDive_0();
        }
    }
    method setDive_0() {
        $!jf_diveP = True;
        $!jf_velocityInterface.zero_0();
        JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().removeListener_1(self);
    }
    method moveRight_0() {
        self.setLastDirection_1($!jf_directionFactory.jf_RIGHT);
        $!jf_directionalInterface.setFrameByDirection_1($!jf_lastDirection);
        $!jf_aiVistor.visit_1(self);
    }
    method moveLeft_0() {
        self.setLastDirection_1($!jf_directionFactory.jf_LEFT);
        $!jf_directionalInterface.setFrameByDirection_1($!jf_lastDirection);
        $!jf_aiVistor.visit_1(self);
    }
    method moveDown_0() {
        self.setLastDirection_1($!jf_directionFactory.jf_DOWN);
        $!jf_directionalInterface.setFrameByDirection_1($!jf_lastDirection);
        $!jf_aiVistor.visit_1(self);
    }
    method moveUp_0() {
        self.setLastDirection_1($!jf_directionFactory.jf_UP);
        $!jf_directionalInterface.setFrameByDirection_1($!jf_lastDirection);
        $!jf_aiVistor.visit_1(self);
    }
    method dive_0() {
        $!jf_directionalInterface.setFrameByDirection_1($!jf_directionOfTarget);
        $!jf_aiVistor.visit_1(self);
    }
    method attack_0() {
        self.org::allbinary::game::ai::BasicAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1);
    }
    method drop_0() {
        if ($!jf_timeDelayHelper.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime)) {
            $!jf_initialDropped = True;
            $!jf_aiVistor.visit_1(self);
        }
    }
    method isBeyondTarget_0() {
        if ((JR.same($!jf_directionOfTarget, $!jf_directionFactory.jf_DOWN))) {
            if ((self.getOwnerLayerInterface_0().getYP_0() > JR.i32($!jf_lastTrackingLayerInterface.getYP_0() + $!jf_MIN_DISTANCE))) {
                return True;
            } else {
                return False;
            }
        } elsif ((JR.same($!jf_directionOfTarget, $!jf_directionFactory.jf_UP))) {
            if ((self.getOwnerLayerInterface_0().getYP_0() < JR.i32($!jf_lastTrackingLayerInterface.getYP_0() + $!jf_MIN_DISTANCE))) {
                return True;
            } else {
                return False;
            }
        } elsif ((JR.same($!jf_directionOfTarget, $!jf_directionFactory.jf_RIGHT))) {
            if ((self.getOwnerLayerInterface_0().getXP_0() > JR.i32($!jf_lastTrackingLayerInterface.getXP_0() + $!jf_MIN_DISTANCE))) {
                return True;
            } else {
                return False;
            }
        } elsif ((JR.same($!jf_directionOfTarget, $!jf_directionFactory.jf_LEFT))) {
            if ((self.getOwnerLayerInterface_0().getXP_0() < JR.i32($!jf_lastTrackingLayerInterface.getXP_0() + $!jf_MIN_DISTANCE))) {
                return True;
            } else {
                return False;
            }
        } else {
            return False;
        }
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onMovement_1($trackingEvent is copy) {
        $!jf_list.add_1($trackingEvent);
    }
    method onDestroyed_1($destroyedEvent is copy) {
        if ((JR.same(self.getOwnerLayerInterface_0(), $destroyedEvent.getLayerInterface_0()))) {
            JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().removeListener_1(self);
            JR.c('org::allbinary::game::combat::destroy::event::DestroyedEventHandler').getInstance_0().removeListener_1(self);
        }
    }
    method setLastDirection_1($lastDirection is copy) {
        $!jf_lastDirection = $lastDirection;
        my $value = self.getLastDirection_0().getValue_0();
        if (($value < 4)) {
            self.org::allbinary::game::ai::BasicAI::setLastKey_1($!jf_directionToKeyMap[$value]);
        }
    }
    method setLastKey_1($lastKey is copy) {
        self.org::allbinary::game::ai::BasicAI::setLastKey_1($lastKey);
        if ((JR.same(self.getLastKey_0(), JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT))) {
            $!jf_lastDirection = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_LEFT;
        } elsif ((JR.same(self.getLastKey_0(), JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN))) {
            $!jf_lastDirection = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_DOWN;
        } elsif ((JR.same(self.getLastKey_0(), JR.c('javax::microedition::lcdui::Canvas').jsget_UP))) {
            $!jf_lastDirection = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_UP;
        } elsif ((JR.same(self.getLastKey_0(), JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT))) {
            $!jf_lastDirection = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_RIGHT;
        }
    }
    method getLastDirection_0() {
        return $!jf_lastDirection;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.org::allbinary::game::ai::BasicAI::toString_0());
        $stringBuffer.append_1(' LastDirection: ');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1(self.getLastDirection_0()));
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAI', org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAI);

