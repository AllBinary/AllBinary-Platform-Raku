# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::util::BasicArrayListD;
need org::allbinary::logic::util::cache::CacheableInterface;
my $jci_BasicArrayListCacheable;

class org::allbinary::logic::util::cache::BasicArrayListCacheable is org::allbinary::util::BasicArrayListD does org::allbinary::logic::util::cache::CacheableInterface {

    submethod TWEAK() { $jci_BasicArrayListCacheable or org::allbinary::logic::util::cache::BasicArrayListCacheable.jclinit; }

    method jclinit() {
        return if $jci_BasicArrayListCacheable;
        $jci_BasicArrayListCacheable = True;
        org::allbinary::util::BasicArrayListD.jclinit;
    }

    method initFields_BasicArrayListCacheable() {
        self;
    }

    method jinit_BasicArrayListCacheable_0() {
        self.jinit_BasicArrayListD_0();
        self.initFields_BasicArrayListCacheable();
        self;
    }
    method getKey_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
}


JR.register('org::allbinary::logic::util::cache::BasicArrayListCacheable', org::allbinary::logic::util::cache::BasicArrayListCacheable);

