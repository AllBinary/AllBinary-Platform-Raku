# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_WaypointBase;
my $jsf_WaypointBase__NULL_WAYPOINT_BASE = Any;

class org::allbinary::game::layer::waypoint::WaypointBase is java::lang::Object does org::allbinary::logic::util::event::EventListenerInterface {
    has $.jf_connectedWaypointList is rw = Any;
    has $.jf_sound is rw = Any;
    has $.jf_allBinaryGameLayerManagerP is rw = Any;

    submethod TWEAK() { $jci_WaypointBase or org::allbinary::game::layer::waypoint::WaypointBase.jclinit; }

    method jclinit() {
        return if $jci_WaypointBase;
        $jci_WaypointBase = True;
        $jsf_WaypointBase__NULL_WAYPOINT_BASE = JR.c('org::allbinary::game::layer::waypoint::WaypointBase').new.jinit_WaypointBase_1(JR.c('org::allbinary::media::audio::NoSound').getInstance_0());
    }
    method jsget_NULL_WAYPOINT_BASE() is rw { $jci_WaypointBase or org::allbinary::game::layer::waypoint::WaypointBase.jclinit; $jsf_WaypointBase__NULL_WAYPOINT_BASE }

    method initFields_WaypointBase() {
        $!jf_connectedWaypointList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_allBinaryGameLayerManagerP = JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').getNullInstance_0();
        self;
    }
    method jinit_WaypointBase_1($sound is copy) {
        self.jinit_Object_0();
        self.initFields_WaypointBase();
        $!jf_sound = $sound;
        self;
    }
    method getSound_0() {
        return $!jf_sound;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        $!jf_allBinaryGameLayerManagerP = $allBinaryGameLayerManager;
    }
    method getConnectedWaypointList_0() {
        return $!jf_connectedWaypointList;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method getPathFindingInfo_1($geographicMapCellPosition is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getPathsList_3($geographicMapCellPosition is copy, $pathFindingInfo is copy, $multipassState is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getPathsListRunnable_1($geographicMapCellPosition is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getPathsListFromCacheOnly_1($geographicMapCellPosition is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method visit_1($unitLayer is copy) {
    }
    method reset_0() {
    }
    method getType_0() {
        return 0;
    }
}


JR.register('org::allbinary::game::layer::waypoint::WaypointBase', org::allbinary::game::layer::waypoint::WaypointBase);

