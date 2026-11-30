# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::BasicLayerProcessor;
my $jci_DestroyedLayerProcessor;
my $jsf_DestroyedLayerProcessor__DESTROYED_LAYER_PROCESSOR = Any;

class org::allbinary::game::combat::destroy::DestroyedLayerProcessor is org::allbinary::layer::BasicLayerProcessor {

    submethod TWEAK() { $jci_DestroyedLayerProcessor or org::allbinary::game::combat::destroy::DestroyedLayerProcessor.jclinit; }

    method jclinit() {
        return if $jci_DestroyedLayerProcessor;
        $jci_DestroyedLayerProcessor = True;
        org::allbinary::layer::BasicLayerProcessor.jclinit;
        $jsf_DestroyedLayerProcessor__DESTROYED_LAYER_PROCESSOR = JR.c('org::allbinary::layer::BasicLayerProcessor').jsget_NULL_LAYER_PROCESSOR;
    }
    method jsget_DESTROYED_LAYER_PROCESSOR() is rw { $jci_DestroyedLayerProcessor or org::allbinary::game::combat::destroy::DestroyedLayerProcessor.jclinit; $jsf_DestroyedLayerProcessor__DESTROYED_LAYER_PROCESSOR }

    method initFields_DestroyedLayerProcessor() {
        self;
    }
    method jinit_DestroyedLayerProcessor_0() {
        self.jinit_BasicLayerProcessor_0();
        self.initFields_DestroyedLayerProcessor();
        self;
    }
    method init_0() {
        $jci_DestroyedLayerProcessor or org::allbinary::game::combat::destroy::DestroyedLayerProcessor.jclinit;
        $jsf_DestroyedLayerProcessor__DESTROYED_LAYER_PROCESSOR = JR.c('org::allbinary::game::combat::destroy::DestroyedLayerProcessor').new.jinit_DestroyedLayerProcessor_0();
    }
    method getInstance_0() {
        $jci_DestroyedLayerProcessor or org::allbinary::game::combat::destroy::DestroyedLayerProcessor.jclinit;
        return $jsf_DestroyedLayerProcessor__DESTROYED_LAYER_PROCESSOR;
    }
    method process_1($allBinaryLayerManager is copy) {
        my $list = self.getList_0();
        my $size = $list.size_0();
        my $destroyedEventHandler = JR.c('org::allbinary::game::combat::destroy::event::DestroyedEventHandler').getInstance_0();
        my $destroyEventCircularStaticPool = JR.c('org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool').getInstance_0();
        my $destroyedEvent = Any;
        my $layerInterface = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $layerInterfaceCanBeNull = $list.jf_objectArray[$index];
            if ((($layerInterfaceCanBeNull).defined)) {
                $layerInterface = $layerInterfaceCanBeNull;
                $allBinaryLayerManager.remove_1($layerInterface);
                $destroyedEvent = $destroyEventCircularStaticPool.getInstanceForLayer_1($layerInterface);
                $destroyedEventHandler.fireEvent_1($destroyedEvent);
            } else {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            }
        }
        }
        $list.clear_0();
    }
}


JR.register('org::allbinary::game::combat::destroy::DestroyedLayerProcessor', org::allbinary::game::combat::destroy::DestroyedLayerProcessor);

