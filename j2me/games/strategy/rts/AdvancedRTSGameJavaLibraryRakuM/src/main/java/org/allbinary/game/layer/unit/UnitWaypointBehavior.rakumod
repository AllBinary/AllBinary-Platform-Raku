# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::WaypointBehaviorBase;
need org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface;
my $jci_UnitWaypointBehavior;

class org::allbinary::game::layer::unit::UnitWaypointBehavior is org::allbinary::game::layer::WaypointBehaviorBase does org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface {
    has $.jf_commonSeps is rw = Any;
    has $.jf_unitWaypointStrings is rw = Any;
    has $.jf_longWeaponRange is rw = 0;
    has $.jf_sensorAction is rw = Any;
    has $.jf_completeTimeDelayHelper is rw = Any;
    has $.jf_currentGeographicMapCellHistoryP is rw = Any;
    has $.jf_lastPathGeographicMapCellPosition is rw = Any;
    has $.jf_currentPathGeographicMapCellPosition is rw = Any;
    has $.jf_FAKE_WAYPOINT_LAYER is rw = Any;
    has $.jf_targetList is rw = Any;
    has $.jf_possibleTargetList is rw = Any;
    has $.jf_associatedAdvancedRTSGameLayer is rw = Any;
    has $.jf_moving is rw = False;
    has $.jf_movingFromStopped is rw = False;
    has $.jf_waypointPathsListP is rw = Any;
    has $.jf_currentTargetDistance is rw = 0;
    has $.jf_currentTargetLayerInterfaceP is rw = Any;
    has $.jf_trackingWaypoint is rw = False;
    has $.jf_repeatedToLong is rw = Any;

    submethod TWEAK() { $jci_UnitWaypointBehavior or org::allbinary::game::layer::unit::UnitWaypointBehavior.jclinit; }

    method jclinit() {
        return if $jci_UnitWaypointBehavior;
        $jci_UnitWaypointBehavior = True;
        org::allbinary::game::layer::WaypointBehaviorBase.jclinit;
    }

    method initFields_UnitWaypointBehavior() {
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_unitWaypointStrings = JR.c('org::allbinary::game::layer::unit::UnitWaypointStrings').getInstance_0();
        $!jf_longWeaponRange = 0;
        $!jf_sensorAction = JR.c('org::allbinary::game::layer::SensorActionFactory').getInstance_0().jf_ATTACK;
        $!jf_lastPathGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_currentPathGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_moving = False;
        $!jf_movingFromStopped = False;
        $!jf_waypointPathsListP = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        $!jf_currentTargetDistance = JR.c('java::lang::Integer').jsget_MAX_VALUE;
        $!jf_currentTargetLayerInterfaceP = JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
        $!jf_repeatedToLong = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(22000);
        self;
    }
    method jinit_UnitWaypointBehavior_2($associatedAdvancedRTSGameLayer is copy, $fakeWaypoint is copy) {
        self.jinit_WaypointBehaviorBase_0();
        self.initFields_UnitWaypointBehavior();
        $!jf_associatedAdvancedRTSGameLayer = $associatedAdvancedRTSGameLayer;
        $!jf_completeTimeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(30000);
        $!jf_targetList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_possibleTargetList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self.setWaypointPathsList_1(JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0());
        $!jf_currentGeographicMapCellHistoryP = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellHistory').new.jinit_GeographicMapCellHistory_0();
        $!jf_FAKE_WAYPOINT_LAYER = $fakeWaypoint;
        self;
    }
    method initRange_1($weaponRange is copy) {
        $!jf_longWeaponRange = JR.idiv($weaponRange, 2);
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onWaypointEvent_1($event is copy) {
        my $advancedRTSGameLayer = $event.getRtsLayer_0();
        $!jf_associatedAdvancedRTSGameLayer.jf_waypointLogHelperP.onWaypointEvent_2($!jf_associatedAdvancedRTSGameLayer, $advancedRTSGameLayer);
        if ($!jf_associatedAdvancedRTSGameLayer.isSelected_0()) {
            self.addWaypointFromUser_1($advancedRTSGameLayer);
        } elsif ($advancedRTSGameLayer.shouldAddWaypointFromBuilding_0()) {
            self.addWaypointFromBuilding_1($advancedRTSGameLayer);
        }
    }
    method addWaypointFromUser_1($advancedRTSGameLayer is copy) {
    }
    method addWaypointFromBuilding_1($advancedRTSGameLayer is copy) {
        if (((JR.same($advancedRTSGameLayer, JR.c('org::allbinary::game::input::form::PrimaryWaypointHelper').getInstance_0().getWaypointLayer_0())) || (JR.same($advancedRTSGameLayer.getParentLayer_0(), $!jf_associatedAdvancedRTSGameLayer.getParentLayer_0())))) {
            if ((!$!jf_targetList.contains_1($advancedRTSGameLayer))) {
                $!jf_associatedAdvancedRTSGameLayer.jf_waypointLogHelperP.addWaypointFromBuilding_2($!jf_associatedAdvancedRTSGameLayer, $advancedRTSGameLayer);
                if ($advancedRTSGameLayer.isDestroyed_0()) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Trying to add a dead: ') ~ JR.str($advancedRTSGameLayer))));
                }
                $!jf_targetList.add_1($advancedRTSGameLayer);
                $!jf_associatedAdvancedRTSGameLayer.jf_waypointLogHelperP.addWaypointFromBuildingList_3($!jf_associatedAdvancedRTSGameLayer, $advancedRTSGameLayer, $!jf_targetList);
            }
        }
    }
    method isWaypointListEmptyOrOnlyTargets_0() {
        return False;
    }
    method insertWaypoint_2($index is copy, $rtsLayer is copy) {
        if (self.canInsertWaypoint_2($index, $rtsLayer)) {
            $!jf_associatedAdvancedRTSGameLayer.jf_waypointLogHelperP.insertWaypoint_4($!jf_associatedAdvancedRTSGameLayer, $index, $rtsLayer, self.getName_0());
            if ($rtsLayer.isDestroyed_0()) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Trying to add a dead: ') ~ JR.str($rtsLayer))));
            }
            $!jf_targetList.addAt_2($index, $rtsLayer);
            $!jf_associatedAdvancedRTSGameLayer.jf_waypointLogHelperP.insertWaypointList_5($!jf_associatedAdvancedRTSGameLayer, $index, $rtsLayer, self.getName_0(), $!jf_targetList);
            return True;
        }
        return False;
    }
    method move_0() {
        if (self.isMoving_0()) {
            self.setMovingFromStopped_1(False);
        } else {
            self.setMovingFromStopped_1(True);
        }
        self.setMoving_1(False);
    }
    method setRandomGeographicMapCellHistory_1($pathsList is copy) {
        my $size = $pathsList.size_0();
        $!jf_associatedAdvancedRTSGameLayer.jf_waypointLogHelperP.setRandomGeographicMapCellHistoryList_2($!jf_associatedAdvancedRTSGameLayer, $pathsList);
        if (($size > 0)) {
            my $geographicMapCellPositionBasicArrayList = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getRandom_1($pathsList);
            self.setGeographicMapCellHistoryPath_1($geographicMapCellPositionBasicArrayList);
        }
    }
    method setGeographicMapCellHistoryPath_1($geographicMapCellPositionBasicArrayList is copy) {
        $!jf_lastPathGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        if ($!jf_associatedAdvancedRTSGameLayer.jf_showMoreCaptionStates) {
            $!jf_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($!jf_unitWaypointStrings.jf_PATHING, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_GREEN);
        }
        $!jf_currentGeographicMapCellHistoryP.init_0();
        $!jf_associatedAdvancedRTSGameLayer.init_2($!jf_currentGeographicMapCellHistoryP, $geographicMapCellPositionBasicArrayList);
        self.setTrackingWaypoint_1(True);
        self.getCompleteTimeDelayHelper_0().setStartTimeTNT_0();
    }
    method canInsertWaypoint_2($index is copy, $rtsLayer is copy) {
        if (($!jf_targetList.size_0() > 4)) {
        } elsif ($!jf_targetList.contains_1($rtsLayer)) {
        } else {
            return True;
        }
        return False;
    }
    method addBuildingChase_2($allbinaryLayer is copy, $cellPosition is copy) {
    }
    method moveAwayFromBuilding_1($buildingLayer is copy) {
        my $geographicMapCellPosition = $!jf_associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0();
        my $list = $buildingLayer.jf_geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0();
        if ($list.contains_1($geographicMapCellPosition)) {
            if (self.insertWaypoint_2(0, $!jf_FAKE_WAYPOINT_LAYER)) {
                $!jf_associatedAdvancedRTSGameLayer.jf_waypointLogHelperP.moveAwayFromBuilding_1($!jf_associatedAdvancedRTSGameLayer);
                self.setCurrentTargetLayerInterface_1($!jf_FAKE_WAYPOINT_LAYER);
                my $pathsList = $buildingLayer.getMoveOutOfBuildAreaPath_1($geographicMapCellPosition);
                $!jf_associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory_1($pathsList);
            }
        }
    }
    method needToMove_0() {
        $!jf_associatedAdvancedRTSGameLayer.jf_waypointLogHelperP.needToMove_2($!jf_associatedAdvancedRTSGameLayer, self);
        if (((self.isTrackingWaypoint_0() || (JR.same($!jf_sensorAction, JR.c('org::allbinary::game::layer::SensorActionFactory').getInstance_0().jf_EVADE))) || (((!JR.same($!jf_currentTargetLayerInterfaceP, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0())) && (self.getCurrentTargetDistance_0() >= JR.i32($!jf_longWeaponRange + $!jf_currentTargetLayerInterfaceP.getHalfHeight_0())))))) {
            $!jf_repeatedToLong.setStartTimeTNT_0();
            return True;
        }
        if ($!jf_repeatedToLong.isTimeTNT_0()) {
            my $message = (JR.s('Repeating too long: ') ~ JR.str(self.getMovementLogicAsString_0()));
            JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2($message, $!jf_associatedAdvancedRTSGameLayer);
        }
        return False;
    }
    method getMovementLogicAsString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('isTrackingWaypoint: ');
        $stringBuffer.appendboolean_1(self.isTrackingWaypoint_0());
        $stringBuffer.append_1(' sensorAction: ');
        $stringBuffer.append_1($!jf_sensorAction.jf_name);
        $stringBuffer.append_1(' getCurrentTargetLayerInterface: ');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($!jf_currentTargetLayerInterfaceP));
        if ((!JR.same($!jf_currentTargetLayerInterfaceP, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0()))) {
            $stringBuffer.append_1(' Target Range: ');
            $stringBuffer.appendint_1(self.getCurrentTargetDistance_0());
            $stringBuffer.append_1(' >= ');
            $stringBuffer.appendint_1(JR.i32($!jf_longWeaponRange + $!jf_currentTargetLayerInterfaceP.getHalfHeight_0()));
        }
        return $stringBuffer.toString_0();
    }
    method isMovingFromStopped_0() {
        return $!jf_movingFromStopped;
    }
    method setMovingFromStopped_1($movingFromStopped is copy) {
        $!jf_movingFromStopped = $movingFromStopped;
    }
    method setWaypointPathsList_1($waypointPathsList is copy) {
        $!jf_waypointPathsListP = $waypointPathsList;
    }
    method getWaypointPathsList_0() {
        return $!jf_waypointPathsListP;
    }
    method isMoving_0() {
        return $!jf_moving;
    }
    method setMoving_1($moving is copy) {
        $!jf_moving = $moving;
    }
    method isTrackingWaypoint_0() {
        return $!jf_trackingWaypoint;
    }
    method getPossibleTargetList_0() {
        return $!jf_possibleTargetList;
    }
    method setLastPathGeographicMapCellPosition_1($lastPathGeographicMapCellPosition is copy) {
        $!jf_lastPathGeographicMapCellPosition = $lastPathGeographicMapCellPosition;
    }
    method getLastPathGeographicMapCellPosition_0() {
        return $!jf_lastPathGeographicMapCellPosition;
    }
    method setCurrentPathGeographicMapCellPosition_1($currentPathGeographicMapCellPosition is copy) {
        $!jf_currentPathGeographicMapCellPosition = $currentPathGeographicMapCellPosition;
    }
    method getCurrentPathGeographicMapCellPosition_0() {
        return $!jf_currentPathGeographicMapCellPosition;
    }
    method setSensorAction_1($sensorAction is copy) {
        $!jf_sensorAction = $sensorAction;
    }
    method getSensorAction_0() {
        return $!jf_sensorAction;
    }
    method setCurrentTargetLayerInterface_1($currentTargetLayerInterface is copy) {
        $!jf_currentTargetLayerInterfaceP = $currentTargetLayerInterface;
    }
    method getCurrentTargetLayerInterface_0() {
        return $!jf_currentTargetLayerInterfaceP;
    }
    method setCurrentTargetDistance_1($currentTargetDistance is copy) {
        $!jf_currentTargetDistance = $currentTargetDistance;
    }
    method getCurrentTargetDistance_0() {
        return $!jf_currentTargetDistance;
    }
    method getCompleteTimeDelayHelper_0() {
        return $!jf_completeTimeDelayHelper;
    }
    method getCurrentGeographicMapCellHistory_0() {
        return $!jf_currentGeographicMapCellHistoryP;
    }
    method setTrackingWaypoint_1($trackingWaypoint is copy) {
        $!jf_trackingWaypoint = $trackingWaypoint;
    }
}


JR.register('org::allbinary::game::layer::unit::UnitWaypointBehavior', org::allbinary::game::layer::unit::UnitWaypointBehavior);

