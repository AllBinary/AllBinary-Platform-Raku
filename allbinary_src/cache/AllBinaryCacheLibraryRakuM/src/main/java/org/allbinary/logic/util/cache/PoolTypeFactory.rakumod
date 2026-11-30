# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_PoolTypeFactory;
my $jsf_PoolTypeFactory__instance = Any;

class org::allbinary::logic::util::cache::PoolTypeFactory is java::lang::Object {
    has $.jf_VECTOR_POOL is rw = Any;

    submethod TWEAK() { $jci_PoolTypeFactory or org::allbinary::logic::util::cache::PoolTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_PoolTypeFactory;
        $jci_PoolTypeFactory = True;
        $jsf_PoolTypeFactory__instance = JR.c('org::allbinary::logic::util::cache::PoolTypeFactory').new.jinit_PoolTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_PoolTypeFactory or org::allbinary::logic::util::cache::PoolTypeFactory.jclinit; $jsf_PoolTypeFactory__instance }

    method initFields_PoolTypeFactory() {
        $!jf_VECTOR_POOL = JR.c('org::allbinary::logic::util::cache::PoolType').new.jinit_PoolType_1(JR.c('org::allbinary::logic::util::cache::CacheTypeFactory').getInstance_0().jf_NO_CACHE);
        self;
    }

    method jinit_PoolTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_PoolTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_PoolTypeFactory or org::allbinary::logic::util::cache::PoolTypeFactory.jclinit;
        return $jsf_PoolTypeFactory__instance;
    }
}


JR.register('org::allbinary::logic::util::cache::PoolTypeFactory', org::allbinary::logic::util::cache::PoolTypeFactory);

