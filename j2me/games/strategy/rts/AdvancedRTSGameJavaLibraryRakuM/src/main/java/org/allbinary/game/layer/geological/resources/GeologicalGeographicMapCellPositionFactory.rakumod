# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface;
my $jci_GeologicalGeographicMapCellPositionFactory;

class org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPositionFactory is java::lang::Object does org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface {
    has $.jf_resourcePerMapCellType is rw = Any;

    submethod TWEAK() { $jci_GeologicalGeographicMapCellPositionFactory or org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_GeologicalGeographicMapCellPositionFactory;
        $jci_GeologicalGeographicMapCellPositionFactory = True;
    }

    method initFields_GeologicalGeographicMapCellPositionFactory() {
        self;
    }
    method jinit_GeologicalGeographicMapCellPositionFactory_1($resourcePerMapCellType is copy) {
        self.jinit_Object_0();
        self.initFields_GeologicalGeographicMapCellPositionFactory();
        $!jf_resourcePerMapCellType = $resourcePerMapCellType;
        self;
    }
    method getInstance_7($geographicMapInterface is copy, $i_column is copy, $i_row is copy, $columns is copy, $rows is copy, $width is copy, $height is copy) {
        my $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        my $resources = JR.i32($!jf_resourcePerMapCellType[$tiledLayer.getCell_2($i_column, $i_row)] + JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0().getAbsoluteNextInt_1(1000));
        return JR.c('org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPosition').new.jinit_GeologicalGeographicMapCellPosition_7($i_column, $i_row, $columns, $rows, $width, $height, JR.c('org::allbinary::game::layer::geological::resources::GeologicalResource').new.jinit_GeologicalResource_1($resources));
    }
}


JR.register('org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPositionFactory', org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPositionFactory);

