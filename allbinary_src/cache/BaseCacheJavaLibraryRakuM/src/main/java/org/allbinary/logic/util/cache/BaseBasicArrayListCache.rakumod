# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_BaseBasicArrayListCache;

class org::allbinary::logic::util::cache::BaseBasicArrayListCache is java::lang::Object {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_BaseBasicArrayListCache or org::allbinary::logic::util::cache::BaseBasicArrayListCache.jclinit; }

    method jclinit() {
        return if $jci_BaseBasicArrayListCache;
        $jci_BaseBasicArrayListCache = True;
    }

    method initFields_BaseBasicArrayListCache() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_BaseBasicArrayListCache_0() {
        self.jinit_Object_0();
        self.initFields_BaseBasicArrayListCache();
        self;
    }
    method log_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('S: ');
        $stringBuffer.appendint_1($!jf_list.size_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::util::cache::BaseBasicArrayListCache', org::allbinary::logic::util::cache::BaseBasicArrayListCache);

