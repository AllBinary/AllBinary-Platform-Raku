# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::LayerPositionFinderInterface;
my $jci_AdvancedRTSGameLayerPositionFinder;
my $jsf_AdvancedRTSGameLayerPositionFinder__instance = Any;

class org::allbinary::game::input::form::AdvancedRTSGameLayerPositionFinder is java::lang::Object does org::allbinary::game::input::LayerPositionFinderInterface {

    submethod TWEAK() { $jci_AdvancedRTSGameLayerPositionFinder or org::allbinary::game::input::form::AdvancedRTSGameLayerPositionFinder.jclinit; }

    method jclinit() {
        return if $jci_AdvancedRTSGameLayerPositionFinder;
        $jci_AdvancedRTSGameLayerPositionFinder = True;
        $jsf_AdvancedRTSGameLayerPositionFinder__instance = JR.c('org::allbinary::game::input::form::AdvancedRTSGameLayerPositionFinder').new.jinit_AdvancedRTSGameLayerPositionFinder_0();
    }
    method jsget_instance() is rw { $jci_AdvancedRTSGameLayerPositionFinder or org::allbinary::game::input::form::AdvancedRTSGameLayerPositionFinder.jclinit; $jsf_AdvancedRTSGameLayerPositionFinder__instance }

    method initFields_AdvancedRTSGameLayerPositionFinder() {
        self;
    }
    method getInstance_0() {
        $jci_AdvancedRTSGameLayerPositionFinder or org::allbinary::game::input::form::AdvancedRTSGameLayerPositionFinder.jclinit;
        return $jsf_AdvancedRTSGameLayerPositionFinder__instance;
    }
    method jinit_AdvancedRTSGameLayerPositionFinder_0() {
        self.jinit_Object_0();
        self.initFields_AdvancedRTSGameLayerPositionFinder();
        self;
    }
    method getLayerInterface_1($geographicMapCellPosition is copy) {
        my $layerInterface = JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0().getLayerInterface_1($geographicMapCellPosition);
        if ((JR.same($layerInterface, JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER))) {
            $layerInterface = JR.c('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory').getInstance_0().getLayerInterface_1($geographicMapCellPosition);
        }
        return $layerInterface;
    }
}


JR.register('org::allbinary::game::input::form::AdvancedRTSGameLayerPositionFinder', org::allbinary::game::input::form::AdvancedRTSGameLayerPositionFinder);

