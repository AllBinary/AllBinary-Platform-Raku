# Generated Code Do Not Modify
# package org.allbinary.game.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::view::ViewPosition;
my $jci_TileLayerPositionIntoViewPosition;

class org::allbinary::game::view::TileLayerPositionIntoViewPosition is org::allbinary::view::ViewPosition {
    has $.jf_tiledLayer is rw = Any;

    submethod TWEAK() { $jci_TileLayerPositionIntoViewPosition or org::allbinary::game::view::TileLayerPositionIntoViewPosition.jclinit; }

    method jclinit() {
        return if $jci_TileLayerPositionIntoViewPosition;
        $jci_TileLayerPositionIntoViewPosition = True;
        org::allbinary::view::ViewPosition.jclinit;
    }

    method initFields_TileLayerPositionIntoViewPosition() {
        $!jf_tiledLayer = JR.c('org::allbinary::layer::NullLayer').getInstance_0();
        self;
    }
    method jinit_TileLayerPositionIntoViewPosition_0() {
        self.jinit_ViewPosition_3(0, 0, 0);
        self.initFields_TileLayerPositionIntoViewPosition();
        self;
    }
    method getX_0() {
        return JR.arith('MINUS', self.org::allbinary::view::ViewPosition::getX_0(), $!jf_tiledLayer.getXP_0());
    }
    method getY_0() {
        return JR.arith('MINUS', self.org::allbinary::view::ViewPosition::getY_0(), $!jf_tiledLayer.getYP_0());
    }
    method getZ_0() {
        return JR.arith('MINUS', self.org::allbinary::view::ViewPosition::getZ_0(), $!jf_tiledLayer.getZP_0());
    }
    method setTiledLayer_1($tiledLayer is copy) {
        $!jf_tiledLayer = $tiledLayer;
    }
}


JR.register('org::allbinary::game::view::TileLayerPositionIntoViewPosition', org::allbinary::game::view::TileLayerPositionIntoViewPosition);

