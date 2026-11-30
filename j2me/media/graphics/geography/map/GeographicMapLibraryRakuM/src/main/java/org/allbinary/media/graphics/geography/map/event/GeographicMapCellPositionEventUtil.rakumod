# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeographicMapCellPositionEventUtil;

class org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventUtil is java::lang::Object {
    has $.jf_geographicMapCellPositionEvent is rw = Any;
    has $.jf_geographicMapCellPositionEventHandler is rw = Any;

    submethod TWEAK() { $jci_GeographicMapCellPositionEventUtil or org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventUtil.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellPositionEventUtil;
        $jci_GeographicMapCellPositionEventUtil = True;
    }

    method initFields_GeographicMapCellPositionEventUtil() {
        $!jf_geographicMapCellPositionEventHandler = JR.c('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler').getInstance_0();
        self;
    }
    method jinit_GeographicMapCellPositionEventUtil_1($anyType is copy) {
        self.jinit_Object_0();
        self.initFields_GeographicMapCellPositionEventUtil();
        $!jf_geographicMapCellPositionEvent = JR.c('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent').new.jinit_GeographicMapCellPositionEvent_2($anyType, JR.c('org::allbinary::graphics::CellPositionFactory').getInstance_0().jf_NONE);
        self;
    }
    method update_1($geographicMapCellPositionTracking is copy) {
        $!jf_geographicMapCellPositionEvent.setGeographicMapCellPosition_1($geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition_0());
        $!jf_geographicMapCellPositionEventHandler.fireEvent_1($!jf_geographicMapCellPositionEvent);
    }
    method remove_1($geographicMapCellPositionTracking is copy) {
        $!jf_geographicMapCellPositionEvent.setGeographicMapCellPosition_1($geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition_0());
        $!jf_geographicMapCellPositionEventHandler.fireRemoveEvent_1($!jf_geographicMapCellPositionEvent);
    }
}


JR.register('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventUtil', org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventUtil);

