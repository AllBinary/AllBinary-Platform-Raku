# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_SimpleGeographicMap;

class org::allbinary::media::graphics::geography::map::SimpleGeographicMap is java::lang::Object {
    has $.jf_commonStrings is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_cellTypeIdToGeographicMapCellType is rw = Any;
    has $.jf_tiledLayer is rw = Any;
    has $.jf_foregroundBasicColor is rw = Any;
    has $.jf_backgroundBasicColor is rw = Any;
    has $.jf_geographicMapCellTypeFactory is rw = Any;

    submethod TWEAK() { $jci_SimpleGeographicMap or org::allbinary::media::graphics::geography::map::SimpleGeographicMap.jclinit; }

    method jclinit() {
        return if $jci_SimpleGeographicMap;
        $jci_SimpleGeographicMap = True;
    }

    method initFields_SimpleGeographicMap() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_foregroundBasicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_NULL_COLOR;
        $!jf_backgroundBasicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_NULL_COLOR;
        $!jf_geographicMapCellTypeFactory = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory').getInstance_0();
        self;
    }
    method jinit_SimpleGeographicMap_6($id is copy, $name is copy, $cellTypeIdToGeographicMapCellType is copy, $tiledLayer is copy, $foregroundBasicColor is copy, $backgroundBasicColor is copy) {
        self.jinit_Object_0();
        self.initFields_SimpleGeographicMap();
        $!jf_id = $id;
        $!jf_name = $name;
        $!jf_cellTypeIdToGeographicMapCellType = $cellTypeIdToGeographicMapCellType;
        $!jf_tiledLayer = $tiledLayer;
        self.setBackgroundBasicColor_1($backgroundBasicColor);
        self.setForegroundBasicColor_1($foregroundBasicColor);
        self;
    }
    method getId_0() {
        return $!jf_id;
    }
    method getName_0() {
        return $!jf_name;
    }
    method reset_0() {
    }
    method getAllBinaryTiledLayer_0() {
        return $!jf_tiledLayer;
    }
    method getCellTypeAt_1($cellPosition is copy) {
        my $i_column = $cellPosition.getColumn_0();
        my $i_row = $cellPosition.getRow_0();
        my $cellTypeId = $!jf_tiledLayer.getCell_2($i_column, $i_row);
        if (($cellTypeId < 0)) {
            $cellTypeId = $!jf_tiledLayer.getAnimatedTile_1($cellTypeId);
        }
        return $!jf_geographicMapCellTypeFactory.get_1($!jf_cellTypeIdToGeographicMapCellType[$cellTypeId]);
    }
    method getCellTypeFromMapCellTypeInt_1($cellTypeId is copy) {
        return $!jf_cellTypeIdToGeographicMapCellType[$cellTypeId];
    }
    method getForegroundBasicColor_0() {
        return $!jf_foregroundBasicColor;
    }
    method setForegroundBasicColor_1($foregroundBasicColor is copy) {
        $!jf_foregroundBasicColor = $foregroundBasicColor;
    }
    method getBackgroundBasicColor_0() {
        return $!jf_backgroundBasicColor;
    }
    method setBackgroundBasicColor_1($backgroundBasicColor is copy) {
        $!jf_backgroundBasicColor = $backgroundBasicColor;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::SimpleGeographicMap', org::allbinary::media::graphics::geography::map::SimpleGeographicMap);

