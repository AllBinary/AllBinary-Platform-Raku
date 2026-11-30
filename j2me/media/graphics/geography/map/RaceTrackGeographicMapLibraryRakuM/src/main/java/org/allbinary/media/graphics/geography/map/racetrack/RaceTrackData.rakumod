# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_RaceTrackData;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData is java::lang::Object {
    has $.jf_tileSetImage is rw = Any;
    has $.jf_miniTileSetImage is rw = Any;
    has $.jf_cellWidth is rw = 0;
    has $.jf_cellHeight is rw = 0;
    has $.jf_miniCellWidth is rw = 0;
    has $.jf_miniCellHeight is rw = 0;
    has $.jf_mapArray is rw = Any;
    has $.jf_cellTypeIdToGeographicMapCellTypeArray is rw = Any;
    has $.jf_NO_OVER_PASSES_ARRAY is rw = Any;
    has $.jf_overPassGeographicMapCellPositionArray is rw = Any;
    has $.jf_id is rw = Any;

    submethod TWEAK() { $jci_RaceTrackData or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackData;
        $jci_RaceTrackData = True;
    }

    method initFields_RaceTrackData() {
        $!jf_tileSetImage = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        $!jf_miniTileSetImage = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        $!jf_cellWidth = 0;
        $!jf_cellHeight = 0;
        $!jf_miniCellWidth = 0;
        $!jf_miniCellHeight = 0;
        $!jf_mapArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY;
        $!jf_cellTypeIdToGeographicMapCellTypeArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY;
        $!jf_NO_OVER_PASSES_ARRAY = JR.newArray(0, Any);
        $!jf_overPassGeographicMapCellPositionArray = $!jf_NO_OVER_PASSES_ARRAY;
        self;
    }
    method jinit_RaceTrackData_7($id is copy, $cellWidth is copy, $cellHeight is copy, $miniCellWidth is copy, $miniCellHeight is copy, $cellTypeIdToGeographicMapCellTypeArray is copy, $mapArray is copy) {
        self.jinit_Object_0();
        self.initFields_RaceTrackData();
        $!jf_id = $id;
        $!jf_cellWidth = $cellWidth;
        $!jf_cellHeight = $cellHeight;
        $!jf_miniCellWidth = $miniCellWidth;
        $!jf_miniCellHeight = $miniCellHeight;
        $!jf_mapArray = $mapArray;
        $!jf_cellTypeIdToGeographicMapCellTypeArray = $cellTypeIdToGeographicMapCellTypeArray;
        self;
    }
    method setMapArray_1($mapArray is copy) {
        $!jf_mapArray = $mapArray;
    }
    method getMapArray_0() {
        return $!jf_mapArray;
    }
    method setCellTypeIdToGeographicMapCellTypeArray_1($cellTypeIdToGeographicMapCellTypeArray is copy) {
        $!jf_cellTypeIdToGeographicMapCellTypeArray = $cellTypeIdToGeographicMapCellTypeArray;
    }
    method getCellTypeIdToGeographicMapCellTypeArray_0() {
        return $!jf_cellTypeIdToGeographicMapCellTypeArray;
    }
    method setCellWidth_1($cellWidth is copy) {
        $!jf_cellWidth = $cellWidth;
    }
    method getCellWidth_0() {
        return $!jf_cellWidth;
    }
    method setCellHeight_1($cellHeight is copy) {
        $!jf_cellHeight = $cellHeight;
    }
    method getCellHeight_0() {
        return $!jf_cellHeight;
    }
    method getOverPassGeographicMapCellPositionArray_0() {
        return $!jf_overPassGeographicMapCellPositionArray;
    }
    method setOverPassGeographicMapCellPositionArray_1($overPassGeographicMapCellPositionArray is copy) {
        $!jf_overPassGeographicMapCellPositionArray = $overPassGeographicMapCellPositionArray;
    }
    method getTileSetImage_0() {
        return $!jf_tileSetImage;
    }
    method setTileSetImage_1($tileSetImage is copy) {
        $!jf_tileSetImage = $tileSetImage;
    }
    method getMiniTileSetImage_0() {
        return $!jf_miniTileSetImage;
    }
    method setMiniTileSetImage_1($miniTileSetImage is copy) {
        $!jf_miniTileSetImage = $miniTileSetImage;
    }
    method getMiniCellWidth_0() {
        return $!jf_miniCellWidth;
    }
    method setMiniCellWidth_1($miniCellWidth is copy) {
        $!jf_miniCellWidth = $miniCellWidth;
    }
    method getMiniCellHeight_0() {
        return $!jf_miniCellHeight;
    }
    method setMiniCellHeight_1($miniCellHeight is copy) {
        $!jf_miniCellHeight = $miniCellHeight;
    }
    method setId_1($id is copy) {
        $!jf_id = $id;
    }
    method getId_0() {
        return $!jf_id;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData', org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData);

