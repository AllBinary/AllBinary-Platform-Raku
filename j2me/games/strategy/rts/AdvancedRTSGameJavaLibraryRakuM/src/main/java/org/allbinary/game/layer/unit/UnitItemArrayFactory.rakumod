# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface;
my $jci_UnitItemArrayFactory;
my $jsf_UnitItemArrayFactory__ITEMS = Any;

class org::allbinary::game::layer::unit::UnitItemArrayFactory is java::lang::Object does org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface {
    has $.jf_commonSeps is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_resources is rw = Any;

    submethod TWEAK() { $jci_UnitItemArrayFactory or org::allbinary::game::layer::unit::UnitItemArrayFactory.jclinit; }

    method jclinit() {
        return if $jci_UnitItemArrayFactory;
        $jci_UnitItemArrayFactory = True;
        $jsf_UnitItemArrayFactory__ITEMS = JR.c('org::allbinary::graphics::form::item::CustomItemUtil').getInstance_0().jf_CUSTOM_ITEM_ARRAY;
    }
    method jsget_ITEMS() is rw { $jci_UnitItemArrayFactory or org::allbinary::game::layer::unit::UnitItemArrayFactory.jclinit; $jsf_UnitItemArrayFactory__ITEMS }

    method initFields_UnitItemArrayFactory() {
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
        self;
    }
    method jinit_UnitItemArrayFactory_1($resources is copy) {
        self.jinit_Object_0();
        self.initFields_UnitItemArrayFactory();
        $!jf_resources = $resources;
        self;
    }
    method createFlagItem_2($flagResources is copy, $layerInterfaceFactoryInterface is copy) {
        my $name = $flagResources.jf_NAME;
        my $index = $name.indexOf_1($!jf_commonSeps.jf_SPACE);
        if (($index >= 0)) {
            $name = $name.substring_1($index);
        }
        return self.createNamedFlagItem_3($flagResources, $name, $layerInterfaceFactoryInterface);
    }
    method createNamedFlagItem_3($flagResources is copy, $name is copy, $layerInterfaceFactoryInterface is copy) {
        my $IMAGE_CACHE = JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0();
        my $image = $IMAGE_CACHE.getWithKey_1($flagResources.jf_RESOURCE_ICON);
        my $item = JR.c('org::allbinary::game::layer::item::LayerInterfaceFactoryImageItem').new.jinit_LayerInterfaceFactoryImageItem_7($name, $image, JR.c('javax::microedition::lcdui::ImageItem').jsget_LAYOUT_DEFAULT, $flagResources.jf_NAME, $!jf_basicColor, [JR.c('org::allbinary::game::layer::item::RTSLayerTextAnimation').new.jinit_RTSLayerTextAnimation_2(JR.c('org::allbinary::game::layer::RTSGameStrings').getInstance_0().jf_DRAGGABLE, $image),], $layerInterfaceFactoryInterface);
        return $item;
    }
    method getItems_0() {
        return $jsf_UnitItemArrayFactory__ITEMS;
    }
    method getResources_0() {
        return $!jf_resources;
    }
    method indexOf_1($basicGameResources is copy) {
        {
            my $index = JR.i32($!jf_resources.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            if ((JR.same($!jf_resources[$index], $basicGameResources))) {
                return $index;
            }
        }
        }
        return JR.i32(-1);
    }
}


JR.register('org::allbinary::game::layer::unit::UnitItemArrayFactory', org::allbinary::game::layer::unit::UnitItemArrayFactory);

