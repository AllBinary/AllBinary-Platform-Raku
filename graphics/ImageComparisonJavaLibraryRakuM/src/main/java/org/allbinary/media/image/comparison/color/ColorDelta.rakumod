# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.color
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterface;
my $jci_ColorDelta;

class org::allbinary::media::image::comparison::color::ColorDelta is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterface {
    has $.jf_rgb1 is rw = 0;
    has $.jf_rgb2 is rw = 0;
    has $.jf_key is rw = Any;

    submethod TWEAK() { $jci_ColorDelta or org::allbinary::media::image::comparison::color::ColorDelta.jclinit; }

    method jclinit() {
        return if $jci_ColorDelta;
        $jci_ColorDelta = True;
    }

    method initFields_ColorDelta() {
        self;
    }
    method jinit_ColorDelta_2($rgb1 is copy, $rgb2 is copy) {
        self.jinit_Object_0();
        self.initFields_ColorDelta();
        self.setRgb1_1($rgb1);
        self.setRgb2_1($rgb2);
        $!jf_key = JR.c('org::allbinary::media::image::comparison::color::ColorDelta').getKey_2($rgb1, $rgb2);
        self;
    }
    method getKey_0() {
        return $!jf_key;
    }
    method getKey_2($rgb1 is copy, $rgb2 is copy) {
        $jci_ColorDelta or org::allbinary::media::image::comparison::color::ColorDelta.jclinit;
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('java::lang::Integer').toString_1($rgb1)).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_UNDERSCORE).append_1(JR.c('java::lang::Integer').toString_1($rgb2)).toString_0();
    }
    method getRgb1_0() {
        return $!jf_rgb1;
    }
    method setRgb1_1($rgb1 is copy) {
        $!jf_rgb1 = $rgb1;
    }
    method getRgb2_0() {
        return $!jf_rgb2;
    }
    method setRgb2_1($rgb2 is copy) {
        $!jf_rgb2 = $rgb2;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('ColorDelta: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1(self.getKey_0())).append_1(' RGB1: ').appendint_1(self.getRgb1_0()).append_1(' RGB2: ').appendint_1(self.getRgb2_0()).toString_0();
    }
}


JR.register('org::allbinary::media::image::comparison::color::ColorDelta', org::allbinary::media::image::comparison::color::ColorDelta);

