# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_GeographicMapCellPositionEvent;

class org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_geographicMapCellPosition is rw = Any;

    submethod TWEAK() { $jci_GeographicMapCellPositionEvent or org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellPositionEvent;
        $jci_GeographicMapCellPositionEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_GeographicMapCellPositionEvent() {
        $!jf_geographicMapCellPosition = JR.c('org::allbinary::graphics::CellPositionFactory').getInstance_0().jf_NONE;
        self;
    }
    method jinit_GeographicMapCellPositionEvent_2($anyType is copy, $geographicMapCellPosition is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_GeographicMapCellPositionEvent();
        $!jf_geographicMapCellPosition = $geographicMapCellPosition;
        self;
    }
    method init_1($anyType is copy) {
        self.setSource_1($anyType);
    }
    method setGeographicMapCellPosition_1($geographicMapCellPosition is copy) {
        $!jf_geographicMapCellPosition = $geographicMapCellPosition;
    }
    method getGeographicMapCellPosition_0() {
        return $!jf_geographicMapCellPosition;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('CellPositionEvent: ');
        $stringBuffer.append_1("\nGeographicMapCellPosition: ");
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1(self.getGeographicMapCellPosition_0()));
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent', org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent);

