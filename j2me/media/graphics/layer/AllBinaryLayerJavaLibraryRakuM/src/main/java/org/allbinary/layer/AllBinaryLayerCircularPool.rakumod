# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::BaseCircularPool;
my $jci_AllBinaryLayerCircularPool;

class org::allbinary::layer::AllBinaryLayerCircularPool is org::allbinary::logic::util::cache::BaseCircularPool {

    submethod TWEAK() { $jci_AllBinaryLayerCircularPool or org::allbinary::layer::AllBinaryLayerCircularPool.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryLayerCircularPool;
        $jci_AllBinaryLayerCircularPool = True;
        org::allbinary::logic::util::cache::BaseCircularPool.jclinit;
    }

    method initFields_AllBinaryLayerCircularPool() {
        self;
    }
    method jinit_AllBinaryLayerCircularPool_0() {
        self.jinit_BaseCircularPool_0();
        self.initFields_AllBinaryLayerCircularPool();
        self;
    }
    method initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface is copy, $total is copy) {
        self.jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($total);
        self.jf_OBJECT_ARRAY = JR.newArray($total, Any);
        {
            my $localIndex = 0;
            loop (; ($localIndex < $total); JR.inc('INT', $localIndex, 1)) {
            self.jf_OBJECT_ARRAY[$localIndex] = $allbinaryLayerFactoryInterface.getInstance_0();
        }
        }
    }
}


JR.register('org::allbinary::layer::AllBinaryLayerCircularPool', org::allbinary::layer::AllBinaryLayerCircularPool);

