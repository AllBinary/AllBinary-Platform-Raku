# Generated Code Do Not Modify
# package org.allbinary.layer.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_LayerManagerEvent;

class org::allbinary::layer::event::LayerManagerEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_layerInterface is rw = Any;
    has $.jf_crud is rw = Any;

    submethod TWEAK() { $jci_LayerManagerEvent or org::allbinary::layer::event::LayerManagerEvent.jclinit; }

    method jclinit() {
        return if $jci_LayerManagerEvent;
        $jci_LayerManagerEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_LayerManagerEvent() {
        $!jf_layerInterface = JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
        self;
    }
    method jinit_LayerManagerEvent_2($layerManager is copy, $crud is copy) {
        self.jinit_AllBinaryEventObject_1($layerManager);
        self.initFields_LayerManagerEvent();
        $!jf_crud = $crud;
        self;
    }
    method getLayerInterface_0() {
        return $!jf_layerInterface;
    }
    method setLayerInterface_1($layerInterface is copy) {
        $!jf_layerInterface = $layerInterface;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1("LayerManagerEvent: \n");
        $stringBuffer.append_1('LayerInterface: ');
        $stringBuffer.append_1(self.getLayerInterface_0().toString_0());
        $stringBuffer.append_1("\nCRUD: ");
        $stringBuffer.append_1($!jf_crud);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::layer::event::LayerManagerEvent', org::allbinary::layer::event::LayerManagerEvent);

