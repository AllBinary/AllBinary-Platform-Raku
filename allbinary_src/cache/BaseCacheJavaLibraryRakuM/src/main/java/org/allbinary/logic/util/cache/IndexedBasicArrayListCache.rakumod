# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::BaseBasicArrayListCache;
need org::allbinary::logic::util::cache::CacheInterface;
my $jci_IndexedBasicArrayListCache;

class org::allbinary::logic::util::cache::IndexedBasicArrayListCache is org::allbinary::logic::util::cache::BaseBasicArrayListCache does org::allbinary::logic::util::cache::CacheInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_size is rw = 0;
    has $.jf_index is rw = 0;

    submethod TWEAK() { $jci_IndexedBasicArrayListCache or org::allbinary::logic::util::cache::IndexedBasicArrayListCache.jclinit; }

    method jclinit() {
        return if $jci_IndexedBasicArrayListCache;
        $jci_IndexedBasicArrayListCache = True;
        org::allbinary::logic::util::cache::BaseBasicArrayListCache.jclinit;
    }

    method initFields_IndexedBasicArrayListCache() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_size = 0;
        $!jf_index = 0;
        self;
    }
    method createCache_1($size is copy) {
        $jci_IndexedBasicArrayListCache or org::allbinary::logic::util::cache::IndexedBasicArrayListCache.jclinit;
        my $indexedBasicArrayListCache = JR.c('org::allbinary::logic::util::cache::IndexedBasicArrayListCache').new.jinit_IndexedBasicArrayListCache_0();
        $indexedBasicArrayListCache.init_1($size);
        return $indexedBasicArrayListCache;
    }
    method jinit_IndexedBasicArrayListCache_0() {
        self.jinit_BaseBasicArrayListCache_0();
        self.initFields_IndexedBasicArrayListCache();
        self;
    }
    method init_1($size is copy) {
        if (($!jf_size < $size)) {
            self.jf_list.ensureCapacity_1($size);
            {
                my $index = JR.i32($size - 1);
                loop (; ($index >= $!jf_size); JR.inc('INT', $index, -1)) {
                self.addDefault_0();
            }
            }
            $!jf_size = $size;
        }
    }
    method getAt_1($index is copy) {
        return self.jf_list.jf_objectArray[$index];
    }
    method addDefault_0() {
    }
    method addObject_1($anyType is copy) {
        self.jf_list.add_1($anyType);
    }
    method add_1($cacheableInterface is copy) {
        self.jf_list.add_1($cacheableInterface);
    }
    method addArray_1($cacheableInterfaces is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Imple'));
    }
    method clear_0() {
        $!jf_index = 0;
    }
}


JR.register('org::allbinary::logic::util::cache::IndexedBasicArrayListCache', org::allbinary::logic::util::cache::IndexedBasicArrayListCache);

