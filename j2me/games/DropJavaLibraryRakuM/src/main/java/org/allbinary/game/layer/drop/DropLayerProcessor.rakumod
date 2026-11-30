# Generated Code Do Not Modify
# package org.allbinary.game.layer.drop
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::BasicLayerProcessor;
my $jci_DropLayerProcessor;
my $jsf_DropLayerProcessor__LAYER_PROCESSOR = Any;

class org::allbinary::game::layer::drop::DropLayerProcessor is org::allbinary::layer::BasicLayerProcessor {

    submethod TWEAK() { $jci_DropLayerProcessor or org::allbinary::game::layer::drop::DropLayerProcessor.jclinit; }

    method jclinit() {
        return if $jci_DropLayerProcessor;
        $jci_DropLayerProcessor = True;
        org::allbinary::layer::BasicLayerProcessor.jclinit;
        $jsf_DropLayerProcessor__LAYER_PROCESSOR = JR.c('org::allbinary::game::layer::drop::DropLayerProcessor').new.jinit_DropLayerProcessor_0();
    }
    method jsget_LAYER_PROCESSOR() is rw { $jci_DropLayerProcessor or org::allbinary::game::layer::drop::DropLayerProcessor.jclinit; $jsf_DropLayerProcessor__LAYER_PROCESSOR }

    method initFields_DropLayerProcessor() {
        self;
    }
    method jinit_DropLayerProcessor_0() {
        self.jinit_BasicLayerProcessor_0();
        self.initFields_DropLayerProcessor();
        self;
    }
    method getInstance_0() {
        $jci_DropLayerProcessor or org::allbinary::game::layer::drop::DropLayerProcessor.jclinit;
        return $jsf_DropLayerProcessor__LAYER_PROCESSOR;
    }
    method process_1($allBinaryLayerManager is copy) {
        my $list = self.getList_0();
        my $size = $list.size_0();
        my $layerInterface = Any;
        my $dropLayerInterface = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $layerInterface = $list.jf_objectArray[$index];
            $dropLayerInterface = $layerInterface;
            $layerInterface = $dropLayerInterface.getDroppedLayer_0();
            $allBinaryLayerManager.append_1($layerInterface);
        }
        }
        $list.clear_0();
    }
}


JR.register('org::allbinary::game::layer::drop::DropLayerProcessor', org::allbinary::game::layer::drop::DropLayerProcessor);

