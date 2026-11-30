# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_RaceTrackStartPointUtil;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTrackStartPointUtil is java::lang::Object {

    submethod TWEAK() { $jci_RaceTrackStartPointUtil or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackStartPointUtil.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackStartPointUtil;
        $jci_RaceTrackStartPointUtil = True;
    }

    method initFields_RaceTrackStartPointUtil() {
        self;
    }

    method jinit_RaceTrackStartPointUtil_0() {
        self.jinit_Object_0();
        self.initFields_RaceTrackStartPointUtil();
        self;
    }
    method get_3($geographicMapInterface is copy, $pathFindingInfo is copy, $index is copy) {
        $jci_RaceTrackStartPointUtil or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackStartPointUtil.jclinit;
        my $list = $pathFindingInfo.getStartPathFindingNodeList_0();
        my $startPathFindingNode = $list.get_1($index);
        my $geographicMapCellPosition = $startPathFindingNode.jf_geographicMapCellPosition;
        my $point = $geographicMapCellPosition.getPoint_0();
        return JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($point.getX_0(), JR.i32($point.getY_0() + $geographicMapInterface.getAllBinaryTiledLayer_0().getHalfCellHeight_0()));
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackStartPointUtil', org::allbinary::media::graphics::geography::map::racetrack::RaceTrackStartPointUtil);

