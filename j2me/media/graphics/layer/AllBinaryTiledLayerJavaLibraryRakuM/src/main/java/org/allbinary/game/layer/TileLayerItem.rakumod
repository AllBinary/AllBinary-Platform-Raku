# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::ABCustomItem;
need org::allbinary::graphics::form::item::ABCustomItemInterface;
my $jci_TileLayerItem;

class org::allbinary::game::layer::TileLayerItem is org::allbinary::graphics::form::item::ABCustomItem does org::allbinary::graphics::form::item::ABCustomItemInterface {
    has $.jf_tiledLayer is rw = Any;

    submethod TWEAK() { $jci_TileLayerItem or org::allbinary::game::layer::TileLayerItem.jclinit; }

    method jclinit() {
        return if $jci_TileLayerItem;
        $jci_TileLayerItem = True;
        org::allbinary::graphics::form::item::ABCustomItem.jclinit;
    }

    method initFields_TileLayerItem() {
        self;
    }
    method jinit_TileLayerItem_6($label is copy, $tiledLayer is copy, $layout is copy, $altText is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ABCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_TileLayerItem();
        $!jf_tiledLayer = $tiledLayer;
        self;
    }
    multi method setOwner_1($owner is copy where { !.defined || JR.instanceOf($_, JR.c('javax::microedition::lcdui::Screen')) }) {
    }
    method getMinimumWidth_0() {
        return $!jf_tiledLayer.getWidth_0();
    }
    method getMinimumHeight_0() {
        return $!jf_tiledLayer.getHeight_0();
    }
    method getMinContentHeight_0() {
        return $!jf_tiledLayer.getHeight_0();
    }
    method getMinContentWidth_0() {
        return $!jf_tiledLayer.getWidth_0();
    }
    method getPrefContentHeight_1($width is copy) {
        return $!jf_tiledLayer.getHeight_0();
    }
    method getPrefContentWidth_1($height is copy) {
        return $!jf_tiledLayer.getWidth_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_tiledLayer.setPosition_3($x, $y, $!jf_tiledLayer.getZP_0());
        $!jf_tiledLayer.paint_1($graphics);
    }
    method paintUnselected_3($graphics is copy, $x is copy, $y is copy) {
    }
    method getLabel_0() {
        return self.org::allbinary::graphics::form::item::ABCustomItem::getLabel_0();
    }
}


JR.register('org::allbinary::game::layer::TileLayerItem', org::allbinary::game::layer::TileLayerItem);

