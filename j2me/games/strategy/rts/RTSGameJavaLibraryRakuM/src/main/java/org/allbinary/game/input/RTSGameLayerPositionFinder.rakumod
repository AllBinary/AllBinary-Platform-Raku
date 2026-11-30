# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::LayerPositionFinderInterface;
my $jci_RTSGameLayerPositionFinder;
my $jsf_RTSGameLayerPositionFinder__instance = Any;

class org::allbinary::game::input::RTSGameLayerPositionFinder is java::lang::Object does org::allbinary::game::input::LayerPositionFinderInterface {

    submethod TWEAK() { $jci_RTSGameLayerPositionFinder or org::allbinary::game::input::RTSGameLayerPositionFinder.jclinit; }

    method jclinit() {
        return if $jci_RTSGameLayerPositionFinder;
        $jci_RTSGameLayerPositionFinder = True;
        $jsf_RTSGameLayerPositionFinder__instance = JR.c('org::allbinary::game::input::RTSGameLayerPositionFinder').new.jinit_RTSGameLayerPositionFinder_0();
    }
    method jsget_instance() is rw { $jci_RTSGameLayerPositionFinder or org::allbinary::game::input::RTSGameLayerPositionFinder.jclinit; $jsf_RTSGameLayerPositionFinder__instance }

    method initFields_RTSGameLayerPositionFinder() {
        self;
    }
    method getInstance_0() {
        $jci_RTSGameLayerPositionFinder or org::allbinary::game::input::RTSGameLayerPositionFinder.jclinit;
        return $jsf_RTSGameLayerPositionFinder__instance;
    }
    method jinit_RTSGameLayerPositionFinder_0() {
        self.jinit_Object_0();
        self.initFields_RTSGameLayerPositionFinder();
        self;
    }
    method getLayerInterface_1($geographicMapCellPosition is copy) {
        return JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0().getLayerInterface_1($geographicMapCellPosition);
    }
}


JR.register('org::allbinary::game::input::RTSGameLayerPositionFinder', org::allbinary::game::input::RTSGameLayerPositionFinder);

