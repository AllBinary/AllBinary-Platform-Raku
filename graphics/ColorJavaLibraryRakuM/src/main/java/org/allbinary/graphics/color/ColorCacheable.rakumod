# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterface;
my $jci_ColorCacheable;

class org::allbinary::graphics::color::ColorCacheable is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterface {
    has $.jf_key is rw = Any;
    has $.jf_color is rw = Any;

    submethod TWEAK() { $jci_ColorCacheable or org::allbinary::graphics::color::ColorCacheable.jclinit; }

    method jclinit() {
        return if $jci_ColorCacheable;
        $jci_ColorCacheable = True;
    }

    method initFields_ColorCacheable() {
        self;
    }
    method jinit_ColorCacheable_1($key is copy) {
        self.jinit_Object_0();
        self.initFields_ColorCacheable();
        $!jf_key = $key;
        $!jf_color = JR.c('org::allbinary::graphics::color::Color').new.jinit_Color_1(($key).intValue_0());
        self;
    }
    method getKey_0() {
        return $!jf_key;
    }
    method getColor_0() {
        return $!jf_color;
    }
    method setColor_1($color is copy) {
        $!jf_color = $color;
    }
}


JR.register('org::allbinary::graphics::color::ColorCacheable', org::allbinary::graphics::color::ColorCacheable);

