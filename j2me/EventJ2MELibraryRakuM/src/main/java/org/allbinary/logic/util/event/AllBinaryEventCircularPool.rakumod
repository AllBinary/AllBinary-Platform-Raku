# Generated Code Do Not Modify
# package org.allbinary.logic.util.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::BaseCircularPool;
my $jci_AllBinaryEventCircularPool;

class org::allbinary::logic::util::event::AllBinaryEventCircularPool is org::allbinary::logic::util::cache::BaseCircularPool {

    submethod TWEAK() { $jci_AllBinaryEventCircularPool or org::allbinary::logic::util::event::AllBinaryEventCircularPool.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryEventCircularPool;
        $jci_AllBinaryEventCircularPool = True;
        org::allbinary::logic::util::cache::BaseCircularPool.jclinit;
    }

    method initFields_AllBinaryEventCircularPool() {
        self;
    }
    method jinit_AllBinaryEventCircularPool_1($max is copy) {
        self.jinit_BaseCircularPool_0();
        self.initFields_AllBinaryEventCircularPool();
        self.jf_OBJECT_ARRAY = JR.newArray($max, Any);
        self.jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($max);
        self;
    }
    method initAllBinaryEventCircularPool_1($allBinaryEventObjectFactoryInterface is copy) {
        self.jf_circularIndexUtil.setIndex_1(0);
        my $size = self.jf_circularIndexUtil.getSize_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            self.jf_OBJECT_ARRAY[$index] = $allBinaryEventObjectFactoryInterface.getInstance_0();
        }
        }
    }
}


JR.register('org::allbinary::logic::util::event::AllBinaryEventCircularPool', org::allbinary::logic::util::event::AllBinaryEventCircularPool);

