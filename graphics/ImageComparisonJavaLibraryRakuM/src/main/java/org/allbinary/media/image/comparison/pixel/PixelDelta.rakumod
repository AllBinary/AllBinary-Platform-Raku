# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.pixel
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterface;
my $jci_PixelDelta;

class org::allbinary::media::image::comparison::pixel::PixelDelta is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterface {
    has $.jf_point is rw = Any;
    has $.jf_colorDelta is rw = Any;
    has $.jf_key is rw = Any;

    submethod TWEAK() { $jci_PixelDelta or org::allbinary::media::image::comparison::pixel::PixelDelta.jclinit; }

    method jclinit() {
        return if $jci_PixelDelta;
        $jci_PixelDelta = True;
    }

    method initFields_PixelDelta() {
        self;
    }
    method jinit_PixelDelta_2($point is copy, $colorDelta is copy) {
        self.jinit_Object_0();
        self.initFields_PixelDelta();
        self.setPoint_1($point);
        self.setColorDelta_1($colorDelta);
        $!jf_key = JR.c('org::allbinary::media::image::comparison::pixel::PixelDelta').getKey_2(self.getPoint_0(), self.getColorDelta_0());
        self;
    }
    method getKey_0() {
        return $!jf_key;
    }
    method getKey_2($point is copy, $colorDelta is copy) {
        $jci_PixelDelta or org::allbinary::media::image::comparison::pixel::PixelDelta.jclinit;
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().appendint_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1($point)).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_UNDERSCORE).append_1($colorDelta.getKey_0().toString_0()).toString_0();
    }
    method getPoint_0() {
        return $!jf_point;
    }
    method setPoint_1($point is copy) {
        $!jf_point = $point;
    }
    method getColorDelta_0() {
        return $!jf_colorDelta;
    }
    method setColorDelta_1($colorDelta is copy) {
        $!jf_colorDelta = $colorDelta;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('PixelDelta: Point: ').append_1($!jf_point.toString_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_colorDelta.toString_0()).toString_0();
    }
}


JR.register('org::allbinary::media::image::comparison::pixel::PixelDelta', org::allbinary::media::image::comparison::pixel::PixelDelta);

