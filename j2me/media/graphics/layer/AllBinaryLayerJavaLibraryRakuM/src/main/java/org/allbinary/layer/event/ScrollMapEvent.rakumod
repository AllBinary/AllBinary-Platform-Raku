# Generated Code Do Not Modify
# package org.allbinary.layer.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_ScrollMapEvent;

class org::allbinary::layer::event::ScrollMapEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_ScrollMapEvent or org::allbinary::layer::event::ScrollMapEvent.jclinit; }

    method jclinit() {
        return if $jci_ScrollMapEvent;
        $jci_ScrollMapEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_ScrollMapEvent() {
        self;
    }
    method jinit_ScrollMapEvent_1($anyType is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_ScrollMapEvent();
        self;
    }
    method setDx_1($dx is copy) {
        $!jf_dx = $dx;
    }
    method getDx_0() {
        return $!jf_dx;
    }
    method setDy_1($dy is copy) {
        $!jf_dy = $dy;
    }
    method getDy_0() {
        return $!jf_dy;
    }
    method setDxDy_2($dx is copy, $dy is copy) {
        $!jf_dx = $dx;
        $!jf_dy = $dy;
    }
}


JR.register('org::allbinary::layer::event::ScrollMapEvent', org::allbinary::layer::event::ScrollMapEvent);

