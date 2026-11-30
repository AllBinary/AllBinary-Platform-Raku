# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::waypoint::WaypointBase;
need org::allbinary::game::layer::building::event::BuildingEventListenerInterface;
my $jci_NoCacheWaypoint;

class org::allbinary::game::layer::waypoint::NoCacheWaypoint is org::allbinary::game::layer::waypoint::WaypointBase does org::allbinary::game::layer::building::event::BuildingEventListenerInterface {
    has $.jf_ownerLayer is rw = Any;

    submethod TWEAK() { $jci_NoCacheWaypoint or org::allbinary::game::layer::waypoint::NoCacheWaypoint.jclinit; }

    method jclinit() {
        return if $jci_NoCacheWaypoint;
        $jci_NoCacheWaypoint = True;
        org::allbinary::game::layer::waypoint::WaypointBase.jclinit;
    }

    method initFields_NoCacheWaypoint() {
        self;
    }
    method jinit_NoCacheWaypoint_2($ownerLayer is copy, $sound is copy) {
        self.jinit_WaypointBase_1($sound);
        self.initFields_NoCacheWaypoint();
        $!jf_ownerLayer = $ownerLayer;
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        self.org::allbinary::game::layer::waypoint::WaypointBase::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
    }
    method releaseCachedPaths_0() {
    }
    method getPathsListFromCacheOnly_1($geographicMapCellPosition is copy) {
        return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
    }
    method getPathsListRunnable_1($geographicMapCellPosition is copy) {
        return self.createPaths_1($geographicMapCellPosition);
    }
    method getEndGeographicMapCellPosition_1($startGeographicMapCellPosition is copy) {
        my $endList = $!jf_ownerLayer.getEndGeographicMapCellPositionList_0();
        my $endGeographicMapCellPosition = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getRandom_1($endList);
        if ((JR.same($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
            {
                my $index = JR.i32($endList.size_0() - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                $endGeographicMapCellPosition = $endList.get_1($index);
                if ((!JR.same($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
                    last;
                }
            }
            }
        }
        return $endGeographicMapCellPosition;
    }
    method createPaths_1($startGeographicMapCellPosition is copy) {
        my $endGeographicMapCellPosition = self.getEndGeographicMapCellPosition_1($startGeographicMapCellPosition);
        if ((!($endGeographicMapCellPosition).defined)) {
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        }
        if ((JR.same($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
            if ($!jf_ownerLayer.shouldHandleStartSameAsEnd_0()) {
                return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Start should not be End: ') ~ JR.str($endGeographicMapCellPosition))));
            }
        }
        my $geographicMapCompositeInterface = self.jf_allBinaryGameLayerManagerP;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        my $raceTrackGeographicMap = $geographicMapInterface;
        my $raceTrackGeographicMapCellTypeFactory = $raceTrackGeographicMap.getGeographicMapCellTypeFactory_0();
        my $customMapGenerator = $raceTrackGeographicMap.getCustomMapGenerator_0();
        $customMapGenerator.copyMapIntoCustomMap_0();
        my $customMapArray = $customMapGenerator.getCustomMapArray_0();
        $customMapArray[$startGeographicMapCellPosition.getRow_0()][$startGeographicMapCellPosition.getColumn_0()] = $raceTrackGeographicMapCellTypeFactory.getStartType_0();
        $customMapArray[$endGeographicMapCellPosition.getRow_0()][$endGeographicMapCellPosition.getColumn_0()] = $raceTrackGeographicMapCellTypeFactory.getEndType_0();
        my $pathFindingInfo = JR.c('org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory').getInstance_0().getInstancePathFindingInfo_2($raceTrackGeographicMap, $customMapArray);
        my $list = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathGenerator').getInstance_0().getInstanceNoCache_3($geographicMapInterface, $pathFindingInfo, 2);
        if (($list.size_0() < 1)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Path may have been cleared by clearing caching'));
        }
        return $list;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onBuildingEvent_1($event is copy) {
    }
    method reset_0() {
        self.getConnectedWaypointList_0().clear_0();
    }
    method visit_1($unitLayer is copy) {
        if ((!JR.same($unitLayer.getGroupInterface_0()[0], $!jf_ownerLayer.getGroupInterface_0()[0]))) {
            return;
        }
        my $size = self.getConnectedWaypointList_0().size_0();
        if (($size > 0)) {
            my $unitWaypointBehavior = $unitLayer.getWaypointBehavior_0();
            while ((self.getConnectedWaypointList_0().size_0() > 0)) {
                my $rtsLayer = self.getConnectedWaypointList_0().get_1(0);
                if ($rtsLayer.isDestroyed_0()) {
                    self.getConnectedWaypointList_0().remove_1($rtsLayer);
                } else {
                    $unitLayer.handleCost_1($!jf_ownerLayer);
                    $unitWaypointBehavior.insertWaypoint_2(0, $rtsLayer);
                    last;
                }
            }
        }
    }
}


JR.register('org::allbinary::game::layer::waypoint::NoCacheWaypoint', org::allbinary::game::layer::waypoint::NoCacheWaypoint);

