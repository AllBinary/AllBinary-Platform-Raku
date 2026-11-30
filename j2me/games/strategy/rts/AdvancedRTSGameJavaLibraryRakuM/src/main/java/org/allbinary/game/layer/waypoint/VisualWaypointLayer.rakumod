# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::waypoint::WaypointLayer;
my $jci_VisualWaypointLayer;

class org::allbinary::game::layer::waypoint::VisualWaypointLayer is org::allbinary::game::layer::waypoint::WaypointLayer {

    submethod TWEAK() { $jci_VisualWaypointLayer or org::allbinary::game::layer::waypoint::VisualWaypointLayer.jclinit; }

    method jclinit() {
        return if $jci_VisualWaypointLayer;
        $jci_VisualWaypointLayer = True;
        org::allbinary::game::layer::waypoint::WaypointLayer.jclinit;
    }

    method initFields_VisualWaypointLayer() {
        self;
    }
    method jinit_VisualWaypointLayer_10($remoteInfo is copy, $parentLayer is copy, $groupInterface is copy, $rootName is copy, $name is copy, $animationInterfaceFactoryInterface is copy, $proceduralAnimationInterfaceFactoryInterface is copy, $rectangle is copy, $x is copy, $y is copy) {
        self.jinit_WaypointLayer_10($remoteInfo, $parentLayer, $groupInterface, $rootName, $name, $animationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y);
        self.initFields_VisualWaypointLayer();
        self;
    }
    method createHudPaintable_0() {
        my $rtsLayerHudPaintable = JR.c('org::allbinary::game::layer::waypoint::WaypointInfoHudPaintableSingleton').getInstance_0();
        $rtsLayerHudPaintable.setBasicColorP_1(self.jf_allBinaryGameLayerManagerP.getForegroundBasicColor_0());
        $rtsLayerHudPaintable.setRtsLayer_1(self);
        return $rtsLayerHudPaintable;
    }
    method getHudPaintable_0() {
        my $rtsLayerHudPaintable = JR.c('org::allbinary::game::layer::waypoint::WaypointInfoHudPaintableSingleton').getInstance_0();
        return $rtsLayerHudPaintable;
    }
}


JR.register('org::allbinary::game::layer::waypoint::VisualWaypointLayer', org::allbinary::game::layer::waypoint::VisualWaypointLayer);

