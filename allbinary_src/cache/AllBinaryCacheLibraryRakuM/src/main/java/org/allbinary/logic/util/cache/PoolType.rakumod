# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_PoolType;

class org::allbinary::logic::util::cache::PoolType is java::lang::Object {
    has $.jf_cacheType is rw = Any;

    submethod TWEAK() { $jci_PoolType or org::allbinary::logic::util::cache::PoolType.jclinit; }

    method jclinit() {
        return if $jci_PoolType;
        $jci_PoolType = True;
    }

    method initFields_PoolType() {
        self;
    }
    method jinit_PoolType_1($cacheType is copy) {
        self.jinit_Object_0();
        self.initFields_PoolType();
        $!jf_cacheType = $cacheType;
        self;
    }
    method getCacheType_0() {
        return $!jf_cacheType;
    }
    method toString_0() {
        my $POOL_TYPE = 'PoolType: ';
        return (JR.s($POOL_TYPE) ~ JR.s(self.getCacheType_0().toString_0()));
    }
}


JR.register('org::allbinary::logic::util::cache::PoolType', org::allbinary::logic::util::cache::PoolType);

