# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicColorCacheFactory;
my $jsf_BasicColorCacheFactory__instance = Any;

class org::allbinary::graphics::color::BasicColorCacheFactory is java::lang::Object {
    has $.jf_hashtable is rw = Any;

    submethod TWEAK() { $jci_BasicColorCacheFactory or org::allbinary::graphics::color::BasicColorCacheFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicColorCacheFactory;
        $jci_BasicColorCacheFactory = True;
        $jsf_BasicColorCacheFactory__instance = JR.c('org::allbinary::graphics::color::BasicColorCacheFactory').new.jinit_BasicColorCacheFactory_0();
    }
    method jsget_instance() is rw { $jci_BasicColorCacheFactory or org::allbinary::graphics::color::BasicColorCacheFactory.jclinit; $jsf_BasicColorCacheFactory__instance }

    method initFields_BasicColorCacheFactory() {
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }
    method getInstance_0() {
        $jci_BasicColorCacheFactory or org::allbinary::graphics::color::BasicColorCacheFactory.jclinit;
        return $jsf_BasicColorCacheFactory__instance;
    }
    method jinit_BasicColorCacheFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicColorCacheFactory();
        self;
    }
    method add_1($basicDefaultColor is copy) {
        $!jf_hashtable.put_2($basicDefaultColor.intValue_0(), $basicDefaultColor);
    }
    method getAndOrCreate_1($integer is copy) {
        my $basicColor = $!jf_hashtable.get_1($integer);
        if ((!($basicColor).defined)) {
            $basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().createInstance_1($integer.intValue_0());
            $!jf_hashtable.put_2($integer, $basicColor);
        }
        return $basicColor;
    }
}


JR.register('org::allbinary::graphics::color::BasicColorCacheFactory', org::allbinary::graphics::color::BasicColorCacheFactory);

