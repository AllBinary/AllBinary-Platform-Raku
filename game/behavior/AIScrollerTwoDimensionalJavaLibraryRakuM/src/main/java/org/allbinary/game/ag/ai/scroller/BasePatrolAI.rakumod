# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_BasePatrolAI;
my $jsf_BasePatrolAI__MAX_DISTANCE = Any;
my $jsf_BasePatrolAI__DIRECTION_ARRAY = Any;
my $jsf_BasePatrolAI__FIRING_DISTANCE = Any;
my $jsf_BasePatrolAI__SPEED = Any;

class org::allbinary::game::ag::ai::scroller::BasePatrolAI is org::allbinary::game::ai::BasicAI {
    has $.jf_maxDistance is rw = Any;
    has $.jf_currentDistance is rw = 0;
    has $.jf_xTotalDistance is rw = 0;
    has $.jf_lastKeyDirection is rw = 0;
    has $.jf_keyDirection is rw = 0;

    submethod TWEAK() { $jci_BasePatrolAI or org::allbinary::game::ag::ai::scroller::BasePatrolAI.jclinit; }

    method jclinit() {
        return if $jci_BasePatrolAI;
        $jci_BasePatrolAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
        $jsf_BasePatrolAI__MAX_DISTANCE = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(2);
        $jsf_BasePatrolAI__DIRECTION_ARRAY = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(3);
        $jsf_BasePatrolAI__FIRING_DISTANCE = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(4);
        $jsf_BasePatrolAI__SPEED = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(5);
    }
    method jsget_MAX_DISTANCE() is rw { $jci_BasePatrolAI or org::allbinary::game::ag::ai::scroller::BasePatrolAI.jclinit; $jsf_BasePatrolAI__MAX_DISTANCE }
    method jsget_DIRECTION_ARRAY() is rw { $jci_BasePatrolAI or org::allbinary::game::ag::ai::scroller::BasePatrolAI.jclinit; $jsf_BasePatrolAI__DIRECTION_ARRAY }
    method jsget_FIRING_DISTANCE() is rw { $jci_BasePatrolAI or org::allbinary::game::ag::ai::scroller::BasePatrolAI.jclinit; $jsf_BasePatrolAI__FIRING_DISTANCE }
    method jsget_SPEED() is rw { $jci_BasePatrolAI or org::allbinary::game::ag::ai::scroller::BasePatrolAI.jclinit; $jsf_BasePatrolAI__SPEED }

    method initFields_BasePatrolAI() {
        $!jf_lastKeyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT;
        $!jf_keyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT;
        self;
    }
    method jinit_BasePatrolAI_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_BasePatrolAI();
        $!jf_maxDistance = $hashtable.get_1($jsf_BasePatrolAI__MAX_DISTANCE);
        $!jf_currentDistance = $!jf_maxDistance.intValue_0();
        self;
    }
    method update_0() {
        self.updateTotalDistance_0();
        self.changeDirectionIfReachedPacingAreaMax_0();
    }
    method updateTotalDistance_0() {
        my $velocityInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
        my $velocityProperties = $velocityInterfaceCompositeInterface.getVelocityProperties_0();
        $!jf_xTotalDistance = JR.i32($!jf_xTotalDistance + $velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0());
    }
    method changeDirectionIfReachedPacingAreaMax_0() {
        my $mathUtil = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0();
        my $totalDistance = $mathUtil.abs_1($!jf_xTotalDistance);
        if (($totalDistance > $!jf_currentDistance)) {
            self.nextDirection_0();
        }
    }
    method nextDirection_0() {
        if ((JR.same($!jf_lastKeyDirection, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT))) {
            $!jf_keyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT;
            $!jf_lastKeyDirection = $!jf_keyDirection;
            $!jf_xTotalDistance = 0;
        } elsif ((JR.same($!jf_lastKeyDirection, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT))) {
            $!jf_keyDirection = JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT;
            $!jf_lastKeyDirection = $!jf_keyDirection;
            $!jf_xTotalDistance = 0;
        }
    }
    method disable_0() {
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::BasePatrolAI', org::allbinary::game::ag::ai::scroller::BasePatrolAI);

