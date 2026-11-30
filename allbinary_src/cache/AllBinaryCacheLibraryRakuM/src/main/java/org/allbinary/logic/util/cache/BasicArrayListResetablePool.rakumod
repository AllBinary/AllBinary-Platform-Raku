# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::AbstractArrayListPool;
my $jci_BasicArrayListResetablePool;

class org::allbinary::logic::util::cache::BasicArrayListResetablePool is org::allbinary::logic::util::cache::AbstractArrayListPool {

    submethod TWEAK() { $jci_BasicArrayListResetablePool or org::allbinary::logic::util::cache::BasicArrayListResetablePool.jclinit; }

    method jclinit() {
        return if $jci_BasicArrayListResetablePool;
        $jci_BasicArrayListResetablePool = True;
        org::allbinary::logic::util::cache::AbstractArrayListPool.jclinit;
    }

    method initFields_BasicArrayListResetablePool() {
        self;
    }
    method jinit_BasicArrayListResetablePool_1($cacheableInterfaceFactoryInterface is copy) {
        self.jinit_AbstractArrayListPool_1($cacheableInterfaceFactoryInterface);
        self.initFields_BasicArrayListResetablePool();
        self;
    }
    method clear_0() {
    }
    method remove_1($key is copy) {
        my $size = self.jf_buffers.size_0();
        if (($size > 0)) {
            return self.jf_buffers.removeAt_1(JR.i32($size - 1));
        } else {
            return self.jf_cacheableInterfaceFactoryInterface.getInstance_1($key);
        }
    }
}


JR.register('org::allbinary::logic::util::cache::BasicArrayListResetablePool', org::allbinary::logic::util::cache::BasicArrayListResetablePool);

