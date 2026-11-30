# Generated Code Do Not Modify
# package org.allbinary.game.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::view::ViewPosition;
my $jci_StaticTileLayerIntoPositionViewPosition;
my $jsf_StaticTileLayerIntoPositionViewPosition__tiledLayer = Any;
my $jsf_StaticTileLayerIntoPositionViewPosition__layer = Any;

class org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition is org::allbinary::view::ViewPosition {

    submethod TWEAK() { $jci_StaticTileLayerIntoPositionViewPosition or org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition.jclinit; }

    method jclinit() {
        return if $jci_StaticTileLayerIntoPositionViewPosition;
        $jci_StaticTileLayerIntoPositionViewPosition = True;
        org::allbinary::view::ViewPosition.jclinit;
        $jsf_StaticTileLayerIntoPositionViewPosition__tiledLayer = JR.c('org::allbinary::layer::NullLayer').getInstance_0();
        $jsf_StaticTileLayerIntoPositionViewPosition__layer = JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
    }
    method jsget_tiledLayer() is rw { $jci_StaticTileLayerIntoPositionViewPosition or org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition.jclinit; $jsf_StaticTileLayerIntoPositionViewPosition__tiledLayer }
    method jsget_layer() is rw { $jci_StaticTileLayerIntoPositionViewPosition or org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition.jclinit; $jsf_StaticTileLayerIntoPositionViewPosition__layer }

    method initFields_StaticTileLayerIntoPositionViewPosition() {
        self;
    }
    method jinit_StaticTileLayerIntoPositionViewPosition_0() {
        self.jinit_ViewPosition_3(0, 0, 0);
        self.initFields_StaticTileLayerIntoPositionViewPosition();
        self;
    }
    method getX_0() {
        return JR.arith('MINUS', self.org::allbinary::view::ViewPosition::getX_0(), $jsf_StaticTileLayerIntoPositionViewPosition__tiledLayer.getXP_0());
    }
    method getY_0() {
        return JR.arith('MINUS', self.org::allbinary::view::ViewPosition::getY_0(), $jsf_StaticTileLayerIntoPositionViewPosition__tiledLayer.getYP_0());
    }
    method getZ_0() {
        return JR.arith('MINUS', self.org::allbinary::view::ViewPosition::getZ_0(), $jsf_StaticTileLayerIntoPositionViewPosition__tiledLayer.getZP_0());
    }
    method setTiledLayer_1($tiledLayer is copy) {
        $jci_StaticTileLayerIntoPositionViewPosition or org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition.jclinit;
        $jsf_StaticTileLayerIntoPositionViewPosition__tiledLayer = $tiledLayer;
    }
}


JR.register('org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition', org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition);

