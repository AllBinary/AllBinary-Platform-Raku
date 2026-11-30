# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
my $jci_WaypointRunnableLogHelper;
my $jsf_WaypointRunnableLogHelper__instance = Any;

class org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper is java::lang::Object {

    submethod TWEAK() { $jci_WaypointRunnableLogHelper or org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper.jclinit; }

    method jclinit() {
        return if $jci_WaypointRunnableLogHelper;
        $jci_WaypointRunnableLogHelper = True;
        $jsf_WaypointRunnableLogHelper__instance = JR.c('org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper').new.jinit_WaypointRunnableLogHelper_0();
    }
    method jsget_instance() is rw { $jci_WaypointRunnableLogHelper or org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper.jclinit; $jsf_WaypointRunnableLogHelper__instance }

    method initFields_WaypointRunnableLogHelper() {
        self;
    }

    method jinit_WaypointRunnableLogHelper_0() {
        self.jinit_Object_0();
        self.initFields_WaypointRunnableLogHelper();
        self;
    }
    method getInstance_0() {
        $jci_WaypointRunnableLogHelper or org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper.jclinit;
        return $jsf_WaypointRunnableLogHelper__instance;
    }
    method start_1($pathFindingLayerInterface is copy) {
    }
    method end_1($pathFindingLayerInterface is copy) {
    }
}


JR.register('org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper', org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper);

