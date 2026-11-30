# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
my $jci_Waypoint2LogHelper;
my $jsf_Waypoint2LogHelper__instance = Any;

class org::allbinary::game::layer::waypoint::Waypoint2LogHelper is java::lang::Object {

    submethod TWEAK() { $jci_Waypoint2LogHelper or org::allbinary::game::layer::waypoint::Waypoint2LogHelper.jclinit; }

    method jclinit() {
        return if $jci_Waypoint2LogHelper;
        $jci_Waypoint2LogHelper = True;
        $jsf_Waypoint2LogHelper__instance = JR.c('org::allbinary::game::layer::waypoint::Waypoint2LogHelper').new.jinit_Waypoint2LogHelper_0();
    }
    method jsget_instance() is rw { $jci_Waypoint2LogHelper or org::allbinary::game::layer::waypoint::Waypoint2LogHelper.jclinit; $jsf_Waypoint2LogHelper__instance }

    method initFields_Waypoint2LogHelper() {
        self;
    }

    method jinit_Waypoint2LogHelper_0() {
        self.jinit_Object_0();
        self.initFields_Waypoint2LogHelper();
        self;
    }
    method getInstance_0() {
        $jci_Waypoint2LogHelper or org::allbinary::game::layer::waypoint::Waypoint2LogHelper.jclinit;
        return $jsf_Waypoint2LogHelper__instance;
    }
    method initRange_3($associatedAdvancedRTSGameLayer is copy, $closeRange is copy, $sensorRange is copy) {
    }
    method processPossibleTarget_6($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy, $layerInterface is copy, $anotherTargetDistance is copy, $isShorterThanCurrentTargetDistance is copy, $isCurrentTargetDestroyed is copy) {
    }
    method processSetTarget_4($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy, $layerInterface is copy, $anotherTargetDistance is copy) {
    }
    method processPossibleTargetCloser_4($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy, $layerInterface is copy, $anotherTargetDistance is copy) {
    }
    method setTarget_4($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy, $layerInterface is copy, $anotherTargetDistance is copy) {
    }
    method setTargetPath_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method setTargetPathIgnoreNewPath_2($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy) {
    }
    method processWaypoint_4($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy, $targetLayer is copy, $size is copy) {
    }
    method processWaypointTracked_2($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy) {
    }
    method processWaypointTrackedVisit_2($associatedAdvancedRTSGameLayer is copy, $geographicMapCellPosition is copy) {
    }
    method processWaypointTrackedWithoutProgress_2($associatedAdvancedRTSGameLayer is copy, $reason is copy) {
    }
    method wander_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method targetDestroyed_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method processTargeting_3($associatedAdvancedRTSGameLayer is copy, $dx is copy, $dy is copy) {
    }
    method processTargetingNonWayPoint_3($associatedAdvancedRTSGameLayer is copy, $dx is copy, $dy is copy) {
    }
    method removeWaypoint_4($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy, $waypointLayer is copy, $reason is copy) {
    }
    method removeWaypointList_3($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy, $list is copy) {
    }
    method removeWaypointClear_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method clearTarget_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method addWaypointFromUser_2($associatedAdvancedRTSGameLayer is copy, $advancedRTSGameLayer is copy) {
    }
    method targetMovedSoRetarget_1($associatedAdvancedRTSGameLayer is copy) {
    }
}


JR.register('org::allbinary::game::layer::waypoint::Waypoint2LogHelper', org::allbinary::game::layer::waypoint::Waypoint2LogHelper);

