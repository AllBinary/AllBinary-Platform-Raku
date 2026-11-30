# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerManager;

class org::allbinary::layer::LayerManager is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_systemWrapper is rw = Any;
    has $.jf_tsUtil is rw = Any;
    has $.jf_layerManagerLogging is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_anyType is rw = Any;

    submethod TWEAK() { $jci_LayerManager or org::allbinary::layer::LayerManager.jclinit; }

    method jclinit() {
        return if $jci_LayerManager;
        $jci_LayerManager = True;
    }

    method initFields_LayerManager() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_systemWrapper = JR.c('org::allbinary::logic::ABSystemWrapper').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_anyType = JR.c('org::allbinary::thread::SynchObject').new.jinit_SynchObject_0();
        self;
    }
    method jinit_LayerManager_1($layerManagerLogging is copy) {
        self.jinit_Object_0();
        self.initFields_LayerManager();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_layerManagerLogging = $layerManagerLogging;
        self;
    }
    method contains_1($layerInterface is copy) {
        return $!jf_list.contains_1($layerInterface);
    }
    method update_1($layerInterface is copy) {
        my $had = $!jf_list.remove_1($layerInterface);
        if ($had) {
            my $nextLayerInterface = Any;
            my $size = $!jf_list.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $nextLayerInterface = $!jf_list.get_1($index);
                if (($layerInterface.getZP_0() > $nextLayerInterface.getZP_0())) {
                    $!jf_list.addAt_2($index, $layerInterface);
                    return;
                }
            }
            }
            $!jf_list.add_1($layerInterface);
        }
    }
    method insert_1($layerInterface is copy) {
        my $nextLayerInterface = Any;
        my $size = $!jf_list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextLayerInterface = $!jf_list.get_1($index);
            if (($layerInterface.getZP_0() > $nextLayerInterface.getZP_0())) {
                self.appendAt_2($layerInterface, $index);
                return;
            }
        }
        }
        self.append_1($layerInterface);
    }
    method append_1($layerInterface is copy) {
        $!jf_layerManagerLogging.append_1($layerInterface);
        $!jf_list.add_1($layerInterface);
    }
    method appendAt_2($layerInterface is copy, $index is copy) {
        $!jf_layerManagerLogging.appendAt_2($layerInterface, $index);
        $!jf_list.addAt_2($index, $layerInterface);
    }
    method remove_1($layerInterface is copy) {
        {;
            $!jf_layerManagerLogging.remove_1($layerInterface);
            my $result = $!jf_list.remove_1($layerInterface);
            $!jf_layerManagerLogging.removeResult_3(self, $layerInterface, $result);
        }
    }
    method getLayerAt_1($index is copy) {
        return $!jf_list.jf_objectArray[$index];
    }
    method getSize_0() {
        return $!jf_list.size_0();
    }
    method cleanup_0() {
        {;
            $!jf_list.clear_0();
            $!jf_layerManagerLogging.clear_0();
            $!jf_tsUtil.gc_0();
            $!jf_tsUtil.gc_0();
        }
    }
    method paint_3($g is copy, $x is copy, $y is copy) {
        {;
            my $comp = Any;
            {
                my $index = $!jf_list.size_0();
                loop (; (JR.inc('INT', $index, -1) >= 0); ) {
                $comp = $!jf_list.jf_objectArray[$index];
                if (((($comp).defined) && $comp.isVisible_0())) {
                    $comp.paint_1($g);
                }
            }
            }
        }
    }
}


JR.register('org::allbinary::layer::LayerManager', org::allbinary::layer::LayerManager);

