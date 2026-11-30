# Generated Code Do Not Modify
# package org.allbinary.game.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::view::ViewPositionFactoryInterface;
my $jci_StaticTileLayerViewPositionFactory;

class org::allbinary::game::view::StaticTileLayerViewPositionFactory is java::lang::Object does org::allbinary::view::ViewPositionFactoryInterface {

    submethod TWEAK() { $jci_StaticTileLayerViewPositionFactory or org::allbinary::game::view::StaticTileLayerViewPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_StaticTileLayerViewPositionFactory;
        $jci_StaticTileLayerViewPositionFactory = True;
    }

    method initFields_StaticTileLayerViewPositionFactory() {
        self;
    }

    method jinit_StaticTileLayerViewPositionFactory_0() {
        self.jinit_Object_0();
        self.initFields_StaticTileLayerViewPositionFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition').new.jinit_StaticTileLayerIntoPositionViewPosition_0();
    }
}


JR.register('org::allbinary::game::view::StaticTileLayerViewPositionFactory', org::allbinary::game::view::StaticTileLayerViewPositionFactory);

