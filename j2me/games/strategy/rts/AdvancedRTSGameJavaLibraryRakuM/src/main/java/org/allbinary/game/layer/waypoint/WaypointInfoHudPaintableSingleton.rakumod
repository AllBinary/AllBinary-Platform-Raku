# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
my $jci_WaypointInfoHudPaintableSingleton;
my $jsf_WaypointInfoHudPaintableSingleton__instance = Any;

class org::allbinary::game::layer::waypoint::WaypointInfoHudPaintableSingleton is java::lang::Object {

    submethod TWEAK() { $jci_WaypointInfoHudPaintableSingleton or org::allbinary::game::layer::waypoint::WaypointInfoHudPaintableSingleton.jclinit; }

    method jclinit() {
        return if $jci_WaypointInfoHudPaintableSingleton;
        $jci_WaypointInfoHudPaintableSingleton = True;
        $jsf_WaypointInfoHudPaintableSingleton__instance = JR.c('org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable').new.jinit_WaypointInfoHudPaintable_0();
    }
    method jsget_instance() is rw { $jci_WaypointInfoHudPaintableSingleton or org::allbinary::game::layer::waypoint::WaypointInfoHudPaintableSingleton.jclinit; $jsf_WaypointInfoHudPaintableSingleton__instance }

    method initFields_WaypointInfoHudPaintableSingleton() {
        self;
    }

    method jinit_WaypointInfoHudPaintableSingleton_0() {
        self.jinit_Object_0();
        self.initFields_WaypointInfoHudPaintableSingleton();
        self;
    }
    method getInstance_0() {
        $jci_WaypointInfoHudPaintableSingleton or org::allbinary::game::layer::waypoint::WaypointInfoHudPaintableSingleton.jclinit;
        return $jsf_WaypointInfoHudPaintableSingleton__instance;
    }
}


JR.register('org::allbinary::game::layer::waypoint::WaypointInfoHudPaintableSingleton', org::allbinary::game::layer::waypoint::WaypointInfoHudPaintableSingleton);

