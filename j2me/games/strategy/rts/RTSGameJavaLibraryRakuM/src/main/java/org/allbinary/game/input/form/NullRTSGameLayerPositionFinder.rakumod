# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::LayerPositionFinderInterface;
my $jci_NullRTSGameLayerPositionFinder;
my $jsf_NullRTSGameLayerPositionFinder__instance = Any;

class org::allbinary::game::input::form::NullRTSGameLayerPositionFinder is java::lang::Object does org::allbinary::game::input::LayerPositionFinderInterface {

    submethod TWEAK() { $jci_NullRTSGameLayerPositionFinder or org::allbinary::game::input::form::NullRTSGameLayerPositionFinder.jclinit; }

    method jclinit() {
        return if $jci_NullRTSGameLayerPositionFinder;
        $jci_NullRTSGameLayerPositionFinder = True;
        $jsf_NullRTSGameLayerPositionFinder__instance = JR.c('org::allbinary::game::input::form::NullRTSGameLayerPositionFinder').new.jinit_NullRTSGameLayerPositionFinder_0();
    }
    method jsget_instance() is rw { $jci_NullRTSGameLayerPositionFinder or org::allbinary::game::input::form::NullRTSGameLayerPositionFinder.jclinit; $jsf_NullRTSGameLayerPositionFinder__instance }

    method initFields_NullRTSGameLayerPositionFinder() {
        self;
    }
    method getInstance_0() {
        $jci_NullRTSGameLayerPositionFinder or org::allbinary::game::input::form::NullRTSGameLayerPositionFinder.jclinit;
        return $jsf_NullRTSGameLayerPositionFinder__instance;
    }
    method jinit_NullRTSGameLayerPositionFinder_0() {
        self.jinit_Object_0();
        self.initFields_NullRTSGameLayerPositionFinder();
        self;
    }
    method getLayerInterface_1($geographicMapCellPosition is copy) {
        my $layerInterface = JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0().getLayerInterface_1($geographicMapCellPosition);
        return $layerInterface;
    }
}


JR.register('org::allbinary::game::input::form::NullRTSGameLayerPositionFinder', org::allbinary::game::input::form::NullRTSGameLayerPositionFinder);

