# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::waypoint::WaypointBase;
need org::allbinary::game::layer::building::event::BuildingEventListenerInterface;
my $jci_MultipassNoCacheWaypoint;

class org::allbinary::game::layer::waypoint::MultipassNoCacheWaypoint is org::allbinary::game::layer::waypoint::WaypointBase does org::allbinary::game::layer::building::event::BuildingEventListenerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_ownerLayer is rw = Any;

    submethod TWEAK() { $jci_MultipassNoCacheWaypoint or org::allbinary::game::layer::waypoint::MultipassNoCacheWaypoint.jclinit; }

    method jclinit() {
        return if $jci_MultipassNoCacheWaypoint;
        $jci_MultipassNoCacheWaypoint = True;
        org::allbinary::game::layer::waypoint::WaypointBase.jclinit;
    }

    method initFields_MultipassNoCacheWaypoint() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_MultipassNoCacheWaypoint_2($ownerLayer is copy, $sound is copy) {
        self.jinit_WaypointBase_1($sound);
        self.initFields_MultipassNoCacheWaypoint();
        $!jf_ownerLayer = $ownerLayer;
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        self.org::allbinary::game::layer::waypoint::WaypointBase::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
    }
    method releaseCachedPaths_0() {
    }
    method getPathFindingInfo_1($geographicMapCellPosition is copy) {
        my $startGeographicMapCellPosition = $geographicMapCellPosition;
        my $endGeographicMapCellPosition = self.getEndGeographicMapCellPosition_1($startGeographicMapCellPosition);
        if ((!($endGeographicMapCellPosition).defined)) {
            return JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo').jsget_NULL_PATH_FINDING_INFO;
        }
        if ((JR.same($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
            if ($!jf_ownerLayer.shouldHandleStartSameAsEnd_0()) {
                return JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo').jsget_NULL_PATH_FINDING_INFO;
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
        return $pathFindingInfo;
    }
    method getPathsList_3($geographicMapCellPosition is copy, $pathFindingInfo is copy, $multipassState is copy) {
        {
            if ((!($pathFindingInfo).defined)) {
                $!jf_logUtil.putF_3((JR.s('pathFindingInfo: ') ~ JR.str($pathFindingInfo)), self, 'getPathsList');
                return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
            }
            my $geographicMapCompositeInterface = self.jf_allBinaryGameLayerManagerP;
            my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            my $list = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathGenerator').getInstance_0().createN_4($geographicMapInterface, $pathFindingInfo, 2, $multipassState);
            if (((($list).defined) && (!JR.same($list, JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0())))) {
                if (($list.size_0() < 1)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Path may have been cleared by clearing caching'));
                }
                return $list;
            }
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
            CATCH { default {
                my $jcaughtN81059 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81059, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81059;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getPathsList', $e);
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN81059);
                }
            } }
        }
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


JR.register('org::allbinary::game::layer::waypoint::MultipassNoCacheWaypoint', org::allbinary::game::layer::waypoint::MultipassNoCacheWaypoint);

