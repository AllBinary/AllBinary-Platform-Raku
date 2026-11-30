# Generated Code Do Not Modify
# package org.allbinary.game.tracking
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_TrackingEvent;

class org::allbinary::game::tracking::TrackingEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_layerInterface is rw = Any;

    submethod TWEAK() { $jci_TrackingEvent or org::allbinary::game::tracking::TrackingEvent.jclinit; }

    method jclinit() {
        return if $jci_TrackingEvent;
        $jci_TrackingEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_TrackingEvent() {
        $!jf_layerInterface = JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
        self;
    }
    method jinit_TrackingEvent_1($allBinaryLayerInterface is copy) {
        self.jinit_AllBinaryEventObject_1($allBinaryLayerInterface);
        self.initFields_TrackingEvent();
        if ((!JR.same($allBinaryLayerInterface, JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0()))) {
            self.setLayerInterface_1($allBinaryLayerInterface);
        }
        self;
    }
    method init_1($anyType is copy) {
        self.setSource_1($anyType);
    }
    method getLayerInterface_0() {
        return $!jf_layerInterface;
    }
    method setLayerInterface_1($layerInterface is copy) {
        $!jf_layerInterface = $layerInterface;
    }
    method setLayerInterfaceForCircularStaticPool_1($layerInterface is copy) {
        $!jf_layerInterface = $layerInterface;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1("TrackingEvent: \n");
        $stringBuffer.append_1('LayerInterface: ');
        $stringBuffer.append_1($!jf_layerInterface.toString_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::tracking::TrackingEvent', org::allbinary::game::tracking::TrackingEvent);

