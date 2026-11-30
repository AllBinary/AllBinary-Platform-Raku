# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_CapitalEvent;

class org::allbinary::game::layer::capital::event::CapitalEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_value is rw = 0;

    submethod TWEAK() { $jci_CapitalEvent or org::allbinary::game::layer::capital::event::CapitalEvent.jclinit; }

    method jclinit() {
        return if $jci_CapitalEvent;
        $jci_CapitalEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_CapitalEvent() {
        self;
    }
    method jinit_CapitalEvent_1($anyType is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_CapitalEvent();
        self;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1("CapitalEvent: Value: \n");
        $stringBuffer.appendint_1(self.getValue_0());
        return $stringBuffer.toString_0();
    }
    method getValue_0() {
        return $!jf_value;
    }
    method setValue_1($value is copy) {
        $!jf_value = $value;
    }
}


JR.register('org::allbinary::game::layer::capital::event::CapitalEvent', org::allbinary::game::layer::capital::event::CapitalEvent);

