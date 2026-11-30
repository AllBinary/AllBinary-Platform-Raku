# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface;
my $jci_SimpleGeographicMapCellPositionFactory;
my $jsf_SimpleGeographicMapCellPositionFactory__NULL_GEOGRAPHIC_MAP_CELL_POSITION = Any;

class org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory is java::lang::Object does org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface {

    submethod TWEAK() { $jci_SimpleGeographicMapCellPositionFactory or org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_SimpleGeographicMapCellPositionFactory;
        $jci_SimpleGeographicMapCellPositionFactory = True;
        $jsf_SimpleGeographicMapCellPositionFactory__NULL_GEOGRAPHIC_MAP_CELL_POSITION = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellPosition').new.jinit_GeographicMapCellPosition_6(JR.i32(-1), JR.i32(-1), JR.i32(-1), JR.i32(-1), JR.i32(-1), JR.i32(-1));
    }
    method jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION() is rw { $jci_SimpleGeographicMapCellPositionFactory or org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory.jclinit; $jsf_SimpleGeographicMapCellPositionFactory__NULL_GEOGRAPHIC_MAP_CELL_POSITION }

    method initFields_SimpleGeographicMapCellPositionFactory() {
        self;
    }

    method jinit_SimpleGeographicMapCellPositionFactory_0() {
        self.jinit_Object_0();
        self.initFields_SimpleGeographicMapCellPositionFactory();
        self;
    }
    method getInstance_7($geographicMapInterface is copy, $i_column is copy, $i_row is copy, $columns is copy, $rows is copy, $width is copy, $height is copy) {
        return JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellPosition').new.jinit_GeographicMapCellPosition_6($i_column, $i_row, $columns, $rows, $width, $height);
    }
}


JR.register('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory);

