# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_CachePolicy;

class org::allbinary::logic::util::cache::CachePolicy is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_maxTime is rw = 0;
    has $.jf_maxSize is rw = 0;

    submethod TWEAK() { $jci_CachePolicy or org::allbinary::logic::util::cache::CachePolicy.jclinit; }

    method jclinit() {
        return if $jci_CachePolicy;
        $jci_CachePolicy = True;
    }

    method initFields_CachePolicy() {
        self;
    }
    method jinit_CachePolicy_3($name is copy, $maxTime is copy, $maxSize is copy) {
        self.jinit_Object_0();
        self.initFields_CachePolicy();
        $!jf_name = $name;
        self.setMaxTime_1($maxTime);
        self.setMaxSize_1($maxSize);
        self;
    }
    method getMaxTime_0() {
        return $!jf_maxTime;
    }
    method setMaxTime_1($maxTime is copy) {
        $!jf_maxTime = $maxTime;
    }
    method getMaxSize_0() {
        return $!jf_maxSize;
    }
    method setMaxSize_1($maxSize is copy) {
        $!jf_maxSize = $maxSize;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::logic::util::cache::CachePolicy', org::allbinary::logic::util::cache::CachePolicy);

