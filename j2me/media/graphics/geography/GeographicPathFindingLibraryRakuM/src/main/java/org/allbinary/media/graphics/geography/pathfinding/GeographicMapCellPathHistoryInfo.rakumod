# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeographicMapCellPathHistoryInfo;

class org::allbinary::media::graphics::geography::pathfinding::GeographicMapCellPathHistoryInfo is java::lang::Object {
    has $.jf_previousGeographicMapCellPosition is rw = Any;
    has $.jf_previousOnPathGeographicMapCellPosition is rw = Any;
    has $.jf_nextUnvisitedOnPathGeographicMapCellPosition is rw = Any;
    has $.jf_nextOnPathGeographicMapCellPosition is rw = Any;
    has $.jf_nextChosenOnPathGeographicMapCellPosition is rw = Any;

    submethod TWEAK() { $jci_GeographicMapCellPathHistoryInfo or org::allbinary::media::graphics::geography::pathfinding::GeographicMapCellPathHistoryInfo.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellPathHistoryInfo;
        $jci_GeographicMapCellPathHistoryInfo = True;
    }

    method initFields_GeographicMapCellPathHistoryInfo() {
        $!jf_previousGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_previousOnPathGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_nextUnvisitedOnPathGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_nextOnPathGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_nextChosenOnPathGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        self;
    }

    method jinit_GeographicMapCellPathHistoryInfo_0() {
        self.jinit_Object_0();
        self.initFields_GeographicMapCellPathHistoryInfo();
        self;
    }
    method getPreviousGeographicMapCellPosition_0() {
        return $!jf_previousGeographicMapCellPosition;
    }
    method setPreviousGeographicMapCellPosition_1($previousGeographicMapCellPosition is copy) {
        $!jf_previousGeographicMapCellPosition = $previousGeographicMapCellPosition;
    }
    method getPreviousOnPathGeographicMapCellPosition_0() {
        return $!jf_previousOnPathGeographicMapCellPosition;
    }
    method setPreviousOnPathGeographicMapCellPosition_1($previousOnPathGeographicMapCellPosition is copy) {
        $!jf_previousOnPathGeographicMapCellPosition = $previousOnPathGeographicMapCellPosition;
    }
    method getNextUnvisitedOnPathGeographicMapCellPosition_0() {
        return $!jf_nextUnvisitedOnPathGeographicMapCellPosition;
    }
    method setNextUnvisitedOnPathGeographicMapCellPosition_1($nextUnvisitedOnPathGeographicMapCellPosition is copy) {
        $!jf_nextUnvisitedOnPathGeographicMapCellPosition = $nextUnvisitedOnPathGeographicMapCellPosition;
    }
    method getNextOnPathGeographicMapCellPosition_0() {
        return $!jf_nextOnPathGeographicMapCellPosition;
    }
    method setNextOnPathGeographicMapCellPosition_1($nextOnPathGeographicMapCellPosition is copy) {
        $!jf_nextOnPathGeographicMapCellPosition = $nextOnPathGeographicMapCellPosition;
    }
    method getNextChosenOnPathGeographicMapCellPosition_0() {
        return $!jf_nextChosenOnPathGeographicMapCellPosition;
    }
    method setNextChosenOnPathGeographicMapCellPosition_1($nextChosenOnPathGeographicMapCellPosition is copy) {
        $!jf_nextChosenOnPathGeographicMapCellPosition = $nextChosenOnPathGeographicMapCellPosition;
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::GeographicMapCellPathHistoryInfo', org::allbinary::media::graphics::geography::pathfinding::GeographicMapCellPathHistoryInfo);

