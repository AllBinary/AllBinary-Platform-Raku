# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::tick::TickableInterface;
my $jci_WaypointBehaviorBase;

class org::allbinary::game::layer::WaypointBehaviorBase is java::lang::Object does org::allbinary::game::tick::TickableInterface {
    has $.jf_ownedWaypointList is rw = Any;
    has $.jf_waypointOverridesAttacking is rw = False;
    has $.jf_waypoint is rw = Any;
    has $.jf_steeringVisitorList is rw = Any;

    submethod TWEAK() { $jci_WaypointBehaviorBase or org::allbinary::game::layer::WaypointBehaviorBase.jclinit; }

    method jclinit() {
        return if $jci_WaypointBehaviorBase;
        $jci_WaypointBehaviorBase = True;
    }

    method initFields_WaypointBehaviorBase() {
        $!jf_waypointOverridesAttacking = True;
        $!jf_waypoint = JR.c('org::allbinary::game::layer::waypoint::WaypointBase').jsget_NULL_WAYPOINT_BASE;
        $!jf_steeringVisitorList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_WaypointBehaviorBase_0() {
        self.jinit_Object_0();
        self.initFields_WaypointBehaviorBase();
        $!jf_ownedWaypointList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1);
        self;
    }
    method getName_0() {
        return JR.getClass(self).getName_0();
    }
    method isRunning_0() {
        return False;
    }
    method processTick_1($allBinaryLayerManager is copy) {
    }
    method getOwnedWaypointList_0() {
        return $!jf_ownedWaypointList;
    }
    method getWaypoint_0() {
        return $!jf_waypoint;
    }
    method setWaypoint_1($waypoint is copy) {
        $!jf_waypoint = $waypoint;
    }
    method getSteeringVisitorList_0() {
        return $!jf_steeringVisitorList;
    }
    method getMovementLogicAsString_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isWaypointListEmptyOrOnlyTargets_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isInSensorRange_2($layerInterface is copy, $targetDistance is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCurrentTargetLayerInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCurrentTargetingStateString_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isTrackingWaypoint_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCurrentPathGeographicMapCellPosition_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCurrentGeographicMapCellHistory_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isWaypointOverridesAttacking_0() {
        return $!jf_waypointOverridesAttacking;
    }
    method getNextUnvisitedPathGeographicMapCellPosition_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method needToMove_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setWaypointPathsList_1($waypointPathsList is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getWaypointPathsList_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setTarget_1($layerInterface is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setTargetWithDistance_2($layerInterface is copy, $anotherTargetDistance is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method clearTarget_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method updatePathOnTargetMove_1($reason is copy) {
    }
}


JR.register('org::allbinary::game::layer::WaypointBehaviorBase', org::allbinary::game::layer::WaypointBehaviorBase);

