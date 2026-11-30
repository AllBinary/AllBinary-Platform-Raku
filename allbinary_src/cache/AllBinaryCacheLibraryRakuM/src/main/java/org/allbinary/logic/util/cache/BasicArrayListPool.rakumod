# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::AbstractArrayListPool;
my $jci_BasicArrayListPool;

class org::allbinary::logic::util::cache::BasicArrayListPool is org::allbinary::logic::util::cache::AbstractArrayListPool {

    submethod TWEAK() { $jci_BasicArrayListPool or org::allbinary::logic::util::cache::BasicArrayListPool.jclinit; }

    method jclinit() {
        return if $jci_BasicArrayListPool;
        $jci_BasicArrayListPool = True;
        org::allbinary::logic::util::cache::AbstractArrayListPool.jclinit;
    }

    method initFields_BasicArrayListPool() {
        self;
    }
    method jinit_BasicArrayListPool_1($cacheableInterfaceFactoryInterface is copy) {
        self.jinit_AbstractArrayListPool_1($cacheableInterfaceFactoryInterface);
        self.initFields_BasicArrayListPool();
        self;
    }
    method clear_0() {
        self.jf_buffers.clear_0();
    }
    method remove_1($key is copy) {
        my $size = self.jf_buffers.size_0();
        if (($size > 0)) {
            return self.jf_buffers.removeAt_1(JR.i32($size - 1));
        } else {
            return self.jf_cacheableInterfaceFactoryInterface.getInstance_1($key);
        }
    }
    method addAll_1($usedList is copy) {
        {
            my $index = $usedList.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            my $anyType = $usedList.jf_objectArray[$index];
            self.add_1($anyType);
        }
        }
        $usedList.clear_0();
    }
    method releaseUsedBackToPool_1($usedList is copy) {
        {
            my $index = $usedList.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            my $list = $usedList.jf_objectArray[$index];
            if (($list.size_0() == 0)) {
                $usedList.removeAt_1($index);
                self.add_1($list);
            }
        }
        }
    }
}


JR.register('org::allbinary::logic::util::cache::BasicArrayListPool', org::allbinary::logic::util::cache::BasicArrayListPool);

