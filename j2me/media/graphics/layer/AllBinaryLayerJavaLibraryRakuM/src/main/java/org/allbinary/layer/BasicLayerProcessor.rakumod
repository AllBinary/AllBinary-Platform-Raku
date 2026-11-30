# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicLayerProcessor;
my $jsf_BasicLayerProcessor__NULL_LAYER_PROCESSOR = Any;

class org::allbinary::layer::BasicLayerProcessor is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_BasicLayerProcessor or org::allbinary::layer::BasicLayerProcessor.jclinit; }

    method jclinit() {
        return if $jci_BasicLayerProcessor;
        $jci_BasicLayerProcessor = True;
        $jsf_BasicLayerProcessor__NULL_LAYER_PROCESSOR = JR.c('org::allbinary::layer::BasicLayerProcessor').new.jinit_BasicLayerProcessor_0();
    }
    method jsget_NULL_LAYER_PROCESSOR() is rw { $jci_BasicLayerProcessor or org::allbinary::layer::BasicLayerProcessor.jclinit; $jsf_BasicLayerProcessor__NULL_LAYER_PROCESSOR }

    method initFields_BasicLayerProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_BasicLayerProcessor_0() {
        self.jinit_Object_0();
        self.initFields_BasicLayerProcessor();
        self;
    }
    method add_1($layerInterface is copy) {
        if ((!$!jf_list.contains_1($layerInterface))) {
            $!jf_list.add_1($layerInterface);
        }
    }
    method process_1($allBinaryLayerManager is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED));
    }
    method getList_0() {
        return $!jf_list;
    }
}


JR.register('org::allbinary::layer::BasicLayerProcessor', org::allbinary::layer::BasicLayerProcessor);

