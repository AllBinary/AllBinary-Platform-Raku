# Generated Code Do Not Modify
# package org.allbinary.game.layer.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::ABCustomImageItem;
my $jci_LayerInterfaceFactoryImageItem;

class org::allbinary::game::layer::item::LayerInterfaceFactoryImageItem is org::allbinary::graphics::form::item::ABCustomImageItem {
    has $.jf_animationArray is rw = Any;
    has $.jf_layerInterfaceFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_LayerInterfaceFactoryImageItem or org::allbinary::game::layer::item::LayerInterfaceFactoryImageItem.jclinit; }

    method jclinit() {
        return if $jci_LayerInterfaceFactoryImageItem;
        $jci_LayerInterfaceFactoryImageItem = True;
        org::allbinary::graphics::form::item::ABCustomImageItem.jclinit;
    }

    method initFields_LayerInterfaceFactoryImageItem() {
        self;
    }
    method jinit_LayerInterfaceFactoryImageItem_7($label is copy, $img is copy, $layout is copy, $altText is copy, $basicColor is copy, $animationArray is copy, $layerInterfaceFactoryInterface is copy) {
        self.jinit_ABCustomImageItem_6($label, $img, $layout, $altText, $basicColor, 0);
        self.initFields_LayerInterfaceFactoryImageItem();
        $!jf_animationArray = $animationArray;
        $!jf_layerInterfaceFactoryInterface = $layerInterfaceFactoryInterface;
        self;
    }
    method getLayerInterfaceFactoryInterface_0() {
        return $!jf_layerInterfaceFactoryInterface;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.org::allbinary::graphics::form::item::ABCustomImageItem::paintXY_3($graphics, $x, $y);
        {
            my $index = $!jf_animationArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationArray[$index].paintXY_3($graphics, $x, $y);
        }
        }
    }
}


JR.register('org::allbinary::game::layer::item::LayerInterfaceFactoryImageItem', org::allbinary::game::layer::item::LayerInterfaceFactoryImageItem);

