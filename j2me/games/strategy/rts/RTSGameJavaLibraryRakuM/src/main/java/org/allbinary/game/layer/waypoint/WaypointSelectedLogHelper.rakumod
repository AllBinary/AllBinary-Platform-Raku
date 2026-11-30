# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::waypoint::WaypointLogHelper;
my $jci_WaypointSelectedLogHelper;
my $jsf_WaypointSelectedLogHelper__instanceC = Any;

class org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper is org::allbinary::game::layer::waypoint::WaypointLogHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_stringUtil is rw = Any;

    submethod TWEAK() { $jci_WaypointSelectedLogHelper or org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper.jclinit; }

    method jclinit() {
        return if $jci_WaypointSelectedLogHelper;
        $jci_WaypointSelectedLogHelper = True;
        org::allbinary::game::layer::waypoint::WaypointLogHelper.jclinit;
        $jsf_WaypointSelectedLogHelper__instanceC = JR.c('org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper').new.jinit_WaypointSelectedLogHelper_0();
    }
    method jsget_instanceC() is rw { $jci_WaypointSelectedLogHelper or org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper.jclinit; $jsf_WaypointSelectedLogHelper__instanceC }

    method initFields_WaypointSelectedLogHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        self;
    }

    method jinit_WaypointSelectedLogHelper_0() {
        self.jinit_WaypointLogHelper_0();
        self.initFields_WaypointSelectedLogHelper();
        self;
    }
    method getInstance_0() {
        $jci_WaypointSelectedLogHelper or org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper.jclinit;
        return $jsf_WaypointSelectedLogHelper__instanceC;
    }
    method onWaypointEvent_2($associatedAdvancedRTSGameLayer is copy, $advancedRTSGameLayer is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1(' onWaypointEvent: ');
        $stringBuffer.append_1($advancedRTSGameLayer.getName_0());
        if ((($advancedRTSGameLayer.getParentLayer_0()).defined)) {
            $stringBuffer.append_1(' With Parent: ');
            $stringBuffer.append_1($advancedRTSGameLayer.getParentLayer_0().getName_0());
        }
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'onWaypointEvent');
    }
    method addWaypointFromBuilding_2($associatedAdvancedRTSGameLayer is copy, $advancedRTSGameLayer is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1(' Adding Waypoint: ');
        $stringBuffer.append_1($advancedRTSGameLayer.getName_0());
        if ((($advancedRTSGameLayer.getParentLayer_0()).defined)) {
            $stringBuffer.append_1(' With Parent: ');
            $stringBuffer.append_1($advancedRTSGameLayer.getParentLayer_0().getName_0());
        }
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: onWaypointEvent');
    }
    method addWaypointFromBuildingList_3($associatedAdvancedRTSGameLayer is copy, $advancedRTSGameLayer is copy, $list is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1(' Waypoints: ');
        $stringBuffer.append_1($!jf_stringUtil.toString_1($list));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: onWaypointEvent');
    }
    method insertWaypoint_4($associatedAdvancedRTSGameLayer is copy, $index is copy, $rtsLayer is copy, $waypointName is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($waypointName);
        $stringBuffer.append_1(' Insert: ');
        $stringBuffer.append_1($rtsLayer.getName_0());
        $stringBuffer.append_1(' for Waypoint: ');
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: insertWaypoint');
    }
    method insertWaypointList_5($associatedAdvancedRTSGameLayer is copy, $index is copy, $rtsLayer is copy, $waypointName is copy, $list is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($waypointName);
        $stringBuffer.append_1(' Insert: ');
        $stringBuffer.append_1($rtsLayer.getName_0());
        $stringBuffer.append_1(' Waypoints: ');
        $stringBuffer.append_1($!jf_stringUtil.toString_1($list));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: insertWaypoint');
    }
    method setRandomGeographicMapCellHistoryList_2($associatedAdvancedRTSGameLayer is copy, $pathsList is copy) {
        my $size = $pathsList.size_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START);
        $stringBuffer.appendint_1($size);
        $stringBuffer.append_1(' -> ');
        $stringBuffer.append_1($!jf_stringUtil.toString_1($pathsList));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: setRandomGeographicMapCellHistory');
    }
    method moveAwayFromBuilding_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' Trying to move away from building').toString_0(), self, 'selected: moveAwayFromBuilding');
    }
    method needToMove_2($associatedAdvancedRTSGameLayer is copy, $unitWaypointBehavior is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1($unitWaypointBehavior.getMovementLogicAsString_0()).toString_0(), self, 'needToMove');
    }
    method setRandomGeographicMapCellHistory_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' pathsList is null').toString_0(), self, 'setRandomGeographicMapCellHistory');
    }
    method setCurrentPathGeographicMapCellPosition_3($associatedAdvancedRTSGameLayer is copy, $existingCurrentPathGeographicMapCellPosition is copy, $currentPathGeographicMapCellPosition is copy) {
        if ((!($existingCurrentPathGeographicMapCellPosition).defined)) {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' currentPathGeographicMapCellPosition: ').append_1($!jf_stringUtil.toString_1($currentPathGeographicMapCellPosition)).toString_0(), self, 'setCurrentPathGeographicMapCellPosition');
        }
    }
    method setNextUnvisitedPathGeographicMapCellPosition_3($associatedAdvancedRTSGameLayer is copy, $existingNextUnvisitedPathGeographicMapCellPosition is copy, $nextUnvisitedPathGeographicMapCellPosition is copy) {
        if ((!JR.same($existingNextUnvisitedPathGeographicMapCellPosition, $nextUnvisitedPathGeographicMapCellPosition))) {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' nextUnvisitedPathGeographicMapCellPosition: ').append_1($!jf_stringUtil.toString_1($nextUnvisitedPathGeographicMapCellPosition)).toString_0(), self, 'setNextUnvisitedPathGeographicMapCellPosition');
        }
    }
}


JR.register('org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper', org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper);

