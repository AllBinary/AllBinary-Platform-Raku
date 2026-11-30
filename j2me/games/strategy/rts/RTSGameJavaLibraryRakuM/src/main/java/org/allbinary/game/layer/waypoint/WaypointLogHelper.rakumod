# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
my $jci_WaypointLogHelper;
my $jsf_WaypointLogHelper__instance = Any;

class org::allbinary::game::layer::waypoint::WaypointLogHelper is java::lang::Object {

    submethod TWEAK() { $jci_WaypointLogHelper or org::allbinary::game::layer::waypoint::WaypointLogHelper.jclinit; }

    method jclinit() {
        return if $jci_WaypointLogHelper;
        $jci_WaypointLogHelper = True;
        $jsf_WaypointLogHelper__instance = JR.c('org::allbinary::game::layer::waypoint::WaypointLogHelper').new.jinit_WaypointLogHelper_0();
    }
    method jsget_instance() is rw { $jci_WaypointLogHelper or org::allbinary::game::layer::waypoint::WaypointLogHelper.jclinit; $jsf_WaypointLogHelper__instance }

    method initFields_WaypointLogHelper() {
        self;
    }

    method jinit_WaypointLogHelper_0() {
        self.jinit_Object_0();
        self.initFields_WaypointLogHelper();
        self;
    }
    method getInstance_0() {
        $jci_WaypointLogHelper or org::allbinary::game::layer::waypoint::WaypointLogHelper.jclinit;
        return $jsf_WaypointLogHelper__instance;
    }
    method onWaypointEvent_2($associatedAdvancedRTSGameLayer is copy, $advancedRTSGameLayer is copy) {
    }
    method addWaypointFromBuilding_2($associatedAdvancedRTSGameLayer is copy, $advancedRTSGameLayer is copy) {
    }
    method addWaypointFromBuildingList_3($associatedAdvancedRTSGameLayer is copy, $advancedRTSGameLayer is copy, $list is copy) {
    }
    method insertWaypoint_4($associatedAdvancedRTSGameLayer is copy, $index is copy, $rtsLayer is copy, $waypointName is copy) {
    }
    method insertWaypointList_5($associatedAdvancedRTSGameLayer is copy, $index is copy, $rtsLayer is copy, $waypointName is copy, $list is copy) {
    }
    method setRandomGeographicMapCellHistoryList_2($associatedAdvancedRTSGameLayer is copy, $pathsList is copy) {
    }
    method moveAwayFromBuilding_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method needToMove_2($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior is copy) {
    }
    method setRandomGeographicMapCellHistory_1($associatedAdvancedRTSGameLayer is copy) {
    }
    method setCurrentPathGeographicMapCellPosition_3($associatedAdvancedRTSGameLayer is copy, $existingCurrentPathGeographicMapCellPosition is copy, $currentPathGeographicMapCellPosition is copy) {
    }
    method setNextUnvisitedPathGeographicMapCellPosition_3($associatedAdvancedRTSGameLayer is copy, $existingNextUnvisitedPathGeographicMapCellPosition is copy, $nextUnvisitedPathGeographicMapCellPosition is copy) {
    }
}


JR.register('org::allbinary::game::layer::waypoint::WaypointLogHelper', org::allbinary::game::layer::waypoint::WaypointLogHelper);

