# Generated Code Do Not Modify
# package org.allbinary.bounds
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::bounds::event::BoundsChangeEventListener;
my $jci_LayerBounds;

class org::allbinary::bounds::LayerBounds is java::lang::Object does org::allbinary::bounds::event::BoundsChangeEventListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_rectangle is rw = Any;

    submethod TWEAK() { $jci_LayerBounds or org::allbinary::bounds::LayerBounds.jclinit; }

    method jclinit() {
        return if $jci_LayerBounds;
        $jci_LayerBounds = True;
    }

    method initFields_LayerBounds() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_LayerBounds_1($rectangle is copy) {
        self.jinit_Object_0();
        self.initFields_LayerBounds();
        $!jf_rectangle = $rectangle;
        self;
    }
    method getRectangleP_0() {
        return $!jf_rectangle;
    }
    method visit_1($boundsVisitorInterface is copy) {
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onBoundsChangeEvent_1($boundsChangeEvent is copy) {
        $!jf_rectangle = $boundsChangeEvent.getRectangle_0();
    }
}


JR.register('org::allbinary::bounds::LayerBounds', org::allbinary::bounds::LayerBounds);

