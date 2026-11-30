# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::NullPathFindingLayer;
need org::allbinary::game::layer::RTSPlayerLayerInterface;
my $jci_NullRTSLayer;
my $jsf_NullRTSLayer__NULL_RTS_LAYER = Any;

class org::allbinary::game::layer::NullRTSLayer is org::allbinary::game::layer::NullPathFindingLayer does org::allbinary::game::layer::RTSPlayerLayerInterface {

    submethod TWEAK() { $jci_NullRTSLayer or org::allbinary::game::layer::NullRTSLayer.jclinit; }

    method jclinit() {
        return if $jci_NullRTSLayer;
        $jci_NullRTSLayer = True;
        org::allbinary::game::layer::NullPathFindingLayer.jclinit;
        $jsf_NullRTSLayer__NULL_RTS_LAYER = JR.c('org::allbinary::game::layer::NullRTSLayer').new.jinit_NullRTSLayer_0();
    }
    method jsget_NULL_RTS_LAYER() is rw { $jci_NullRTSLayer or org::allbinary::game::layer::NullRTSLayer.jclinit; $jsf_NullRTSLayer__NULL_RTS_LAYER }

    method initFields_NullRTSLayer() {
        self;
    }

    method jinit_NullRTSLayer_0() {
        self.jinit_NullPathFindingLayer_0();
        self.initFields_NullRTSLayer();
        self;
    }
    method getName_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method processInput_1($layerManager is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method initInputProcessors_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getGameNotificationHud_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCurrentScrollSelectionForm_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setCurrentScrollSelectionForm_1($currentScrollSelectionForm is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getBuildingScrollSelectionForm_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getPlayerGameInput_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method onEvent_1($eventObject is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method onDestroyed_1($destroyedEvent is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method processTick_1($allBinaryLayerManager is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCapital_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getRTSFormInput_0() {
        return JR.c('org::allbinary::game::input::form::NullRTSFormInputFactory').getInstance_0();
    }
    method add_1($sound is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getPlayerOwnedRTSLayers_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method implmentsArtificialIntelligenceCompositeInterface_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::game::layer::NullRTSLayer', org::allbinary::game::layer::NullRTSLayer);

