# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeographicMapCellPositionTracking;

class org::allbinary::media::graphics::geography::map::GeographicMapCellPositionTracking is java::lang::Object {
    has $.jf_currentGeographicMapCellPosition is rw = Any;
    has $.jf_previousGeographicMapCellPosition is rw = Any;
    has $.jf_newGeographicMapCellPosition is rw = Any;
    has $.jf_currentCellType is rw = Any;

    submethod TWEAK() { $jci_GeographicMapCellPositionTracking or org::allbinary::media::graphics::geography::map::GeographicMapCellPositionTracking.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellPositionTracking;
        $jci_GeographicMapCellPositionTracking = True;
    }

    method initFields_GeographicMapCellPositionTracking() {
        $!jf_currentGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_previousGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_newGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_currentCellType = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellType').jsget_NULL_GEOGRAPHIC_MAP_CELL_TYPE;
        self;
    }
    method jinit_GeographicMapCellPositionTracking_0() {
        self.jinit_Object_0();
        self.initFields_GeographicMapCellPositionTracking();
        self;
    }
    method getCurrentOverCellType_1($geographicMap is copy) {
        my $geographicMapCellPosition = $!jf_currentGeographicMapCellPosition;
        if ((!JR.same($geographicMapCellPosition, $!jf_previousGeographicMapCellPosition))) {
            $!jf_currentCellType = $geographicMap.getCellTypeAt_1($geographicMapCellPosition);
        }
        return $!jf_currentCellType;
    }
    method updateStart_2($gameCanvasInterface is copy, $layer is copy) {
        if ((!JR.same($gameCanvasInterface, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            my $geographicMapCompositeInterface = $gameCanvasInterface.getLayerManager_0();
            my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            $!jf_newGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2(JR.i32($layer.getXP_0() + $layer.getHalfWidth_0()), JR.i32($layer.getYP_0() + $layer.getHalfHeight_0()));
            if ((!JR.same($!jf_newGeographicMapCellPosition, $!jf_currentGeographicMapCellPosition))) {
                $!jf_currentGeographicMapCellPosition = $!jf_newGeographicMapCellPosition;
                return True;
            }
        }
        return False;
    }
    method updateEnd_0() {
        if ((!JR.same($!jf_currentGeographicMapCellPosition, $!jf_previousGeographicMapCellPosition))) {
            $!jf_previousGeographicMapCellPosition = $!jf_currentGeographicMapCellPosition;
            return True;
        }
        return False;
    }
    method getPreviousGeographicMapCellPosition_0() {
        return $!jf_previousGeographicMapCellPosition;
    }
    method getCurrentGeographicMapCellPosition_0() {
        return $!jf_currentGeographicMapCellPosition;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapCellPositionTracking', org::allbinary::media::graphics::geography::map::GeographicMapCellPositionTracking);

