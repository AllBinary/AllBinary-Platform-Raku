# Generated Code Do Not Modify
# package org.allbinary.game.view
use v6.d;
need JR;
need java::lang::Object;
my $jci_TileLayerPositionIntoViewPositionUtil;

class org::allbinary::game::view::TileLayerPositionIntoViewPositionUtil is java::lang::Object {

    submethod TWEAK() { $jci_TileLayerPositionIntoViewPositionUtil or org::allbinary::game::view::TileLayerPositionIntoViewPositionUtil.jclinit; }

    method jclinit() {
        return if $jci_TileLayerPositionIntoViewPositionUtil;
        $jci_TileLayerPositionIntoViewPositionUtil = True;
    }

    method initFields_TileLayerPositionIntoViewPositionUtil() {
        self;
    }

    method jinit_TileLayerPositionIntoViewPositionUtil_0() {
        self.jinit_Object_0();
        self.initFields_TileLayerPositionIntoViewPositionUtil();
        self;
    }
    method init_2($gameCanvasInterface is copy, $viewPosition is copy) {
        $jci_TileLayerPositionIntoViewPositionUtil or org::allbinary::game::view::TileLayerPositionIntoViewPositionUtil.jclinit;
        my $geographicMapCompositeInterface = $gameCanvasInterface.getLayerManager_0();
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        my $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        $viewPosition.setTiledLayer_1($tiledLayer);
    }
}


JR.register('org::allbinary::game::view::TileLayerPositionIntoViewPositionUtil', org::allbinary::game::view::TileLayerPositionIntoViewPositionUtil);

