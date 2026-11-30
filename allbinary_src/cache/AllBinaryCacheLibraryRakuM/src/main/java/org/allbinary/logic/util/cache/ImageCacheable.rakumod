# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageCacheable;

class org::allbinary::logic::util::cache::ImageCacheable is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_ImageCacheable or org::allbinary::logic::util::cache::ImageCacheable.jclinit; }

    method jclinit() {
        return if $jci_ImageCacheable;
        $jci_ImageCacheable = True;
    }

    method initFields_ImageCacheable() {
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_ImageCacheable_2($name is copy, $anyType is copy) {
        self.jinit_Object_0();
        self.initFields_ImageCacheable();
        self;
    }
    method getKey_0() {
        return $!jf_name;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::logic::util::cache::ImageCacheable', org::allbinary::logic::util::cache::ImageCacheable);

