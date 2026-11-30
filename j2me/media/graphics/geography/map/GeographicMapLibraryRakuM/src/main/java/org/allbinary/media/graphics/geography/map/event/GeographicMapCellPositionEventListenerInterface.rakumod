# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_GeographicMapCellPositionEventListenerInterface;

role org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GeographicMapCellPositionEventListenerInterface;
        $jci_GeographicMapCellPositionEventListenerInterface = True;
    }
    
    
}


JR.register('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventListenerInterface', org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventListenerInterface);
JR.register('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventListenerInterface_jstatics', org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventListenerInterface_jstatics);
#jdeclare: onGeographicMapCellPositionEvent_1 onRemoveGeographicMapCellPositionEvent_1

