# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::waypoint::Waypoint;
my $jci_WorkWaypoint;
my $jsf_WorkWaypoint__ID = Any;

class org::allbinary::game::layer::waypoint::WorkWaypoint is org::allbinary::game::layer::waypoint::Waypoint {

    submethod TWEAK() { $jci_WorkWaypoint or org::allbinary::game::layer::waypoint::WorkWaypoint.jclinit; }

    method jclinit() {
        return if $jci_WorkWaypoint;
        $jci_WorkWaypoint = True;
        org::allbinary::game::layer::waypoint::Waypoint.jclinit;
        $jsf_WorkWaypoint__ID = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(25);
    }
    method jsget_ID() is rw { $jci_WorkWaypoint or org::allbinary::game::layer::waypoint::WorkWaypoint.jclinit; $jsf_WorkWaypoint__ID }

    method initFields_WorkWaypoint() {
        self;
    }
    method jinit_WorkWaypoint_1($ownerLayer is copy) {
        self.jinit_Waypoint_2($ownerLayer, JR.c('org::allbinary::media::audio::WorkSound').getInstance_0());
        self.initFields_WorkWaypoint();
        self;
    }
    method visit_1($unitLayer is copy) {
        if ((!JR.same($unitLayer.getGroupInterface_0()[0], self.jf_ownerLayer.getGroupInterface_0()[0]))) {
            return;
        }
        my $size = self.getConnectedWaypointList_0().size_0();
        if (($size > 0)) {
            my $occupyList = self.jf_ownerLayer.getGeographicMapCellPositionArea_0().getOccupyingGeographicMapCellPositionList_0();
            my $outOfResources = True;
            my $geologicalGeographicMapCellPosition = Any;
            my $geologicalResource = Any;
            {
                my $index = $occupyList.size_0();
                loop (; (JR.inc('INT', $index, -1) >= 0); ) {
                $geologicalGeographicMapCellPosition = $occupyList.get_1($index);
                $geologicalResource = $geologicalGeographicMapCellPosition.getGeologicalResource_0();
                if (($geologicalResource.getTotal_0() >= 1)) {
                    $outOfResources = False;
                    my $maxResourceLoad = $unitLayer.getMaxResourceLoad_0();
                    $geologicalResource.remove_1($maxResourceLoad);
                    $unitLayer.setLoad_1($maxResourceLoad);
                }
            }
            }
            my $waypointInfoHudPaintable = self.jf_ownerLayer.getHudPaintable_0();
            if ((JR.same(self.jf_ownerLayer, $waypointInfoHudPaintable.getRtsLayer_0()))) {
                $waypointInfoHudPaintable.updateSelectionInfo_0();
            }
            if ((!$outOfResources)) {
                my $unitWaypointBehavior = $unitLayer.getWaypointBehavior_0();
                my $rtsLayer = Any;
                while ((self.getConnectedWaypointList_0().size_0() > 0)) {
                    $rtsLayer = self.getConnectedWaypointList_0().get_1(0);
                    if ($rtsLayer.isDestroyed_0()) {
                        self.getConnectedWaypointList_0().remove_1($rtsLayer);
                    } else {
                        $unitWaypointBehavior.insertWaypoint_2(0, $rtsLayer);
                        last;
                    }
                }
            }
        }
    }
    method getType_0() {
        return 2;
    }
}


JR.register('org::allbinary::game::layer::waypoint::WorkWaypoint', org::allbinary::game::layer::waypoint::WorkWaypoint);

