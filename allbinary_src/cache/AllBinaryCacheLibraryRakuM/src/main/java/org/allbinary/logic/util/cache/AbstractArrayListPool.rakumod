# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::PoolInterface;
my $jci_AbstractArrayListPool;

class org::allbinary::logic::util::cache::AbstractArrayListPool is java::lang::Object does org::allbinary::logic::util::cache::PoolInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_buffers is rw = Any;
    has $.jf_cacheableInterfaceFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_AbstractArrayListPool or org::allbinary::logic::util::cache::AbstractArrayListPool.jclinit; }

    method jclinit() {
        return if $jci_AbstractArrayListPool;
        $jci_AbstractArrayListPool = True;
    }

    method initFields_AbstractArrayListPool() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_buffers = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_AbstractArrayListPool_1($cacheableInterfaceFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_AbstractArrayListPool();
        $!jf_cacheableInterfaceFactoryInterface = $cacheableInterfaceFactoryInterface;
        self;
    }
    method clear_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method remove_1($key is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method add_1($cacheableInterface is copy) {
        $!jf_buffers.add_1($cacheableInterface);
    }
    method addArray_1($cacheableInterfaces is copy) {
        {
            my $index = 0;
            loop (; ($index < $cacheableInterfaces.elems); JR.inc('INT', $index, 1)) {
            $!jf_buffers.add_1($cacheableInterfaces[$index]);
        }
        }
    }
}


JR.register('org::allbinary::logic::util::cache::AbstractArrayListPool', org::allbinary::logic::util::cache::AbstractArrayListPool);

