# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_RTSLayerEvent;

class org::allbinary::game::layer::RTSLayerEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_rtsLayer is rw = Any;

    submethod TWEAK() { $jci_RTSLayerEvent or org::allbinary::game::layer::RTSLayerEvent.jclinit; }

    method jclinit() {
        return if $jci_RTSLayerEvent;
        $jci_RTSLayerEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_RTSLayerEvent() {
        $!jf_rtsLayer = JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER;
        self;
    }
    method jinit_RTSLayerEvent_1($rtsLayer is copy) {
        self.jinit_AllBinaryEventObject_1($rtsLayer);
        self.initFields_RTSLayerEvent();
        self;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1("RTSLayerEvent: \n");
        $stringBuffer.append_1('RTSLayer: ');
        $stringBuffer.append_1(self.getRtsLayer_0().toString_0());
        return $stringBuffer.toString_0();
    }
    method getRtsLayer_0() {
        return $!jf_rtsLayer;
    }
    method setRtsLayer_1($rtsLayer is copy) {
        $!jf_rtsLayer = $rtsLayer;
    }
}


JR.register('org::allbinary::game::layer::RTSLayerEvent', org::allbinary::game::layer::RTSLayerEvent);

