# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_WaypointEventHandlerFactory;
my $jsf_WaypointEventHandlerFactory__eventHandlerArray = Any;

class org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory is java::lang::Object {

    submethod TWEAK() { $jci_WaypointEventHandlerFactory or org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory.jclinit; }

    method jclinit() {
        return if $jci_WaypointEventHandlerFactory;
        $jci_WaypointEventHandlerFactory = True;
        $jsf_WaypointEventHandlerFactory__eventHandlerArray = [JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandler').new.jinit_WaypointEventHandler_0(), JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandler').new.jinit_WaypointEventHandler_0(), JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandler').new.jinit_WaypointEventHandler_0(), JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandler').new.jinit_WaypointEventHandler_0(), JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandler').new.jinit_WaypointEventHandler_0(), JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandler').new.jinit_WaypointEventHandler_0(), JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandler').new.jinit_WaypointEventHandler_0(), JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandler').new.jinit_WaypointEventHandler_0(), JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandler').new.jinit_WaypointEventHandler_0(), JR.c('org::allbinary::game::layer::waypoint::event::WaypointEventHandler').new.jinit_WaypointEventHandler_0(),];
    }
    method jsget_eventHandlerArray() is rw { $jci_WaypointEventHandlerFactory or org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory.jclinit; $jsf_WaypointEventHandlerFactory__eventHandlerArray }

    method initFields_WaypointEventHandlerFactory() {
        self;
    }

    method jinit_WaypointEventHandlerFactory_0() {
        self.jinit_Object_0();
        self.initFields_WaypointEventHandlerFactory();
        self;
    }
    method getInstance_1($groupInterface is copy) {
        $jci_WaypointEventHandlerFactory or org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory.jclinit;
        my $groupId = $groupInterface.getGroupId_0();
        return $jsf_WaypointEventHandlerFactory__eventHandlerArray[$groupId];
    }
    method removeAll_0() {
        $jci_WaypointEventHandlerFactory or org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory.jclinit;
        {
            my $index = JR.i32($jsf_WaypointEventHandlerFactory__eventHandlerArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_WaypointEventHandlerFactory__eventHandlerArray[$index].removeAllListeners_0();
        }
        }
    }
}


JR.register('org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory', org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory);

