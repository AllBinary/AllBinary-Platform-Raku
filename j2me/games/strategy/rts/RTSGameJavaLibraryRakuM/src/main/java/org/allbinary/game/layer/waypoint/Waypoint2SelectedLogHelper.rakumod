# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::waypoint::Waypoint2LogHelper;
my $jci_Waypoint2SelectedLogHelper;
my $jsf_Waypoint2SelectedLogHelper__instanceC = Any;

class org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper is org::allbinary::game::layer::waypoint::Waypoint2LogHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_positionStrings is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_ENEMY_POSSIBLE_TARGET is rw = Any;
    has $.jf_CLOSE_RANGE is rw = Any;
    has $.jf_SENSOR_RANGE is rw = Any;
    has $.jf_ONLY_TARGETS is rw = Any;
    has $.jf_SHORTER_THAN_CURRENT_TARGET_DISTANCE is rw = Any;
    has $.jf_CURRENT_TARGET_DESTROYED is rw = Any;
    has $.jf_CURRENT_TARGET_NOT_AVAILABLE is rw = Any;
    has $.jf_PROCESS_POSSIBLE_TARGET is rw = Any;

    submethod TWEAK() { $jci_Waypoint2SelectedLogHelper or org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper.jclinit; }

    method jclinit() {
        return if $jci_Waypoint2SelectedLogHelper;
        $jci_Waypoint2SelectedLogHelper = True;
        org::allbinary::game::layer::waypoint::Waypoint2LogHelper.jclinit;
        $jsf_Waypoint2SelectedLogHelper__instanceC = JR.c('org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper').new.jinit_Waypoint2SelectedLogHelper_0();
    }
    method jsget_instanceC() is rw { $jci_Waypoint2SelectedLogHelper or org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper.jclinit; $jsf_Waypoint2SelectedLogHelper__instanceC }

    method initFields_Waypoint2SelectedLogHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_positionStrings = JR.c('org::allbinary::math::PositionStrings').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_ENEMY_POSSIBLE_TARGET = ' Enemy Possible Target: ';
        $!jf_CLOSE_RANGE = 'closeRange: ';
        $!jf_SENSOR_RANGE = ' sensorRange: ';
        $!jf_ONLY_TARGETS = ' Only Targets: ';
        $!jf_SHORTER_THAN_CURRENT_TARGET_DISTANCE = ' isShorterThanCurrentTargetDistance: ';
        $!jf_CURRENT_TARGET_DESTROYED = ' isCurrentTargetDestroyed: ';
        $!jf_CURRENT_TARGET_NOT_AVAILABLE = ' isCurrentTargetNotAvailable: ';
        $!jf_PROCESS_POSSIBLE_TARGET = 'selected: processPossibleTarget1';
        self;
    }

    method jinit_Waypoint2SelectedLogHelper_0() {
        self.jinit_Waypoint2LogHelper_0();
        self.initFields_Waypoint2SelectedLogHelper();
        self;
    }
    method getInstance_0() {
        $jci_Waypoint2SelectedLogHelper or org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper.jclinit;
        return $jsf_Waypoint2SelectedLogHelper__instanceC;
    }
    method initRange_3($associatedAdvancedRTSGameLayer is copy, $closeRange is copy, $sensorRange is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_CLOSE_RANGE);
        $stringBuffer.appendint_1($closeRange);
        $stringBuffer.append_1($!jf_SENSOR_RANGE);
        $stringBuffer.appendint_1($sensorRange);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: initRange');
    }
    method processPossibleTarget_6($associatedAdvancedRTSGameLayer is copy, $waypointBehaviorBase is copy, $layerInterface is copy, $anotherTargetDistance is copy, $isShorterThanCurrentTargetDistance is copy, $isCurrentTargetDestroyed is copy) {
        if (($waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0() && $waypointBehaviorBase.isInSensorRange_2($layerInterface, $anotherTargetDistance))) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
            $stringBuffer.append_1($!jf_ONLY_TARGETS);
            $stringBuffer.appendboolean_1($waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0());
            $stringBuffer.append_1($!jf_SHORTER_THAN_CURRENT_TARGET_DISTANCE);
            $stringBuffer.appendboolean_1($isShorterThanCurrentTargetDistance);
            $stringBuffer.append_1($!jf_CURRENT_TARGET_DESTROYED);
            $stringBuffer.appendboolean_1($isCurrentTargetDestroyed);
            $stringBuffer.append_1($!jf_CURRENT_TARGET_NOT_AVAILABLE);
            $stringBuffer.appendboolean_1(((!($waypointBehaviorBase.getCurrentTargetLayerInterface_0()).defined)));
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_PROCESS_POSSIBLE_TARGET);
        }
    }
    method processSetTarget_4($associatedAdvancedRTSGameLayer is copy, $waypointBehaviorBase is copy, $layerInterface is copy, $anotherTargetDistance is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($waypointBehaviorBase.getCurrentTargetingStateString_0());
        $stringBuffer.append_1($!jf_ENEMY_POSSIBLE_TARGET);
        $stringBuffer.append_1($layerInterface.getName_0());
        $stringBuffer.append_1(' anotherTargetDistance: ');
        $stringBuffer.appendint_1($anotherTargetDistance);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: processPossibleTarget2');
    }
    method processPossibleTargetCloser_4($associatedAdvancedRTSGameLayer is copy, $waypointBehaviorBase is copy, $layerInterface is copy, $anotherTargetDistance is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($waypointBehaviorBase.getCurrentTargetingStateString_0());
        $stringBuffer.append_1($!jf_ENEMY_POSSIBLE_TARGET);
        $stringBuffer.append_1($layerInterface.getName_0());
        $stringBuffer.append_1(' anotherTargetDistance: ');
        $stringBuffer.appendint_1($anotherTargetDistance);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: processPossibleTarget3');
    }
    method setTarget_4($associatedAdvancedRTSGameLayer is copy, $waypointBehaviorBase is copy, $layerInterface is copy, $anotherTargetDistance is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($waypointBehaviorBase.getName_0());
        $stringBuffer.append_1(' targeting: ');
        $stringBuffer.append_1($layerInterface.getName_0());
        $stringBuffer.append_1(' at: ');
        $stringBuffer.appendint_1($anotherTargetDistance);
        $stringBuffer.append_1(' instead of: ');
        $stringBuffer.append_1($waypointBehaviorBase.getCurrentTargetingStateString_0());
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: setTarget');
    }
    method setTargetPath_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3('Target Destroyed', self, 'selected: setTargetPath');
    }
    method setTargetPathIgnoreNewPath_2($associatedAdvancedRTSGameLayer is copy, $waypointBehaviorBase is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1(' Set Path To Target: ');
        $stringBuffer.append_1($waypointBehaviorBase.getCurrentTargetLayerInterface_0().getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_stringUtil.toString_1($waypointBehaviorBase.getCurrentTargetLayerInterface_0()));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: setTargetPath');
    }
    method processWaypoint_4($associatedAdvancedRTSGameLayer is copy, $waypointBehaviorBase is copy, $targetLayer is copy, $size is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1(' Size: ');
        $stringBuffer.appendint_1($size);
        $stringBuffer.append_1(' Waypoint: ');
        $stringBuffer.append_1($targetLayer.getName_0());
        $stringBuffer.append_1(' Target: ');
        $stringBuffer.append_1($!jf_stringUtil.toString_1($waypointBehaviorBase.getCurrentTargetLayerInterface_0()));
        $stringBuffer.append_1(' isTrackingWaypoint: ');
        $stringBuffer.appendboolean_1($waypointBehaviorBase.isTrackingWaypoint_0());
        $stringBuffer.append_1(' WaypointOverridesAttacking: ');
        $stringBuffer.appendboolean_1($waypointBehaviorBase.isWaypointOverridesAttacking_0());
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: processWaypoint');
    }
    method processWaypointTracked_2($associatedAdvancedRTSGameLayer is copy, $waypointBehaviorBase is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1(' currentPathGeographicMapCellPosition: ');
        $stringBuffer.append_1($!jf_stringUtil.toString_1($waypointBehaviorBase.getCurrentPathGeographicMapCellPosition_0()));
        $stringBuffer.append_1(' nextUnvisitedPathGeographicMapCellPosition: ');
        $stringBuffer.append_1($!jf_stringUtil.toString_1($waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()));
        $stringBuffer.append_1(' Tracked: ');
        $stringBuffer.append_1($!jf_stringUtil.toString_1($waypointBehaviorBase.getCurrentGeographicMapCellHistory_0().getTracked_0()));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: processWaypoint');
    }
    method processWaypointTrackedVisit_2($associatedAdvancedRTSGameLayer is copy, $geographicMapCellPosition is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1(' Visited: ');
        $stringBuffer.append_1($!jf_stringUtil.toString_1($geographicMapCellPosition));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: processWaypoint');
    }
    method processWaypointTrackedWithoutProgress_2($associatedAdvancedRTSGameLayer is copy, $reason is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1($reason).toString_0(), self, 'turnTo');
    }
    method wander_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3($associatedAdvancedRTSGameLayer.getName_0(), self, 'wander');
    }
    method targetDestroyed_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' Target Destroyed').toString_0(), self, 'selected: processTargeting');
    }
    method processTargeting_3($associatedAdvancedRTSGameLayer is copy, $dx is copy, $dy is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_positionStrings.jf_DX_LABEL);
        $stringBuffer.appendint_1($dx);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_positionStrings.jf_DY_LABEL);
        $stringBuffer.appendint_1($dy);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: processTargeting');
    }
    method processTargetingNonWayPoint_3($associatedAdvancedRTSGameLayer is copy, $dx is copy, $dy is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1(' Targeting Non Waypoint ');
        $stringBuffer.append_1($!jf_positionStrings.jf_DX_LABEL);
        $stringBuffer.appendint_1($dx);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_positionStrings.jf_DY_LABEL);
        $stringBuffer.appendint_1($dy);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: processTargeting');
    }
    method removeWaypoint_4($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy, $waypointLayer is copy, $reason is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($unitWaypointBehavior2.getName_0());
        $stringBuffer.append_1(' remove: ');
        $stringBuffer.append_1($waypointLayer.getName_0());
        $stringBuffer.append_1(' because: ');
        $stringBuffer.append_1($reason);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: removeWaypoint');
    }
    method removeWaypointList_3($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior2 is copy, $list is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($unitWaypointBehavior2.getName_0());
        $stringBuffer.append_1(' Waypoints: ');
        $stringBuffer.append_1($!jf_stringUtil.toString_1($list));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: removeWaypoint');
    }
    method removeWaypointClear_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' Clearing removed waypoint').toString_0(), self, 'selected: removeWaypoint');
    }
    method clearTarget_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' Cleared Target').toString_0(), self, 'selected: clearTarget');
    }
    method addWaypointFromUser_2($associatedAdvancedRTSGameLayer is copy, $advancedRTSGameLayer is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1(' Adding Waypoint to Selected: ');
        $stringBuffer.append_1($advancedRTSGameLayer.getName_0());
        if ((($advancedRTSGameLayer.getParentLayer_0()).defined)) {
            $stringBuffer.append_1(' With Parent: ');
            $stringBuffer.append_1($advancedRTSGameLayer.getParentLayer_0().getName_0());
        }
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: onWaypointEvent');
    }
    method targetMovedSoRetarget_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' - target moved so retargeting').toString_0(), self, 'turnTo');
    }
}


JR.register('org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper', org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper);

