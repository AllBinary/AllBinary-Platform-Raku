# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterface;
my $jci_BufferedImageCacheable;

class org::allbinary::media::image::cache::BufferedImageCacheable is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterface {
    has $.jf_key is rw = Any;
    has $.jf_bufferedImage is rw = Any;

    submethod TWEAK() { $jci_BufferedImageCacheable or org::allbinary::media::image::cache::BufferedImageCacheable.jclinit; }

    method jclinit() {
        return if $jci_BufferedImageCacheable;
        $jci_BufferedImageCacheable = True;
    }

    method initFields_BufferedImageCacheable() {
        self;
    }
    method jinit_BufferedImageCacheable_1($key is copy) {
        self.jinit_Object_0();
        self.initFields_BufferedImageCacheable();
        $!jf_key = $key;
        self.setBufferedImage_1(JR.c('java::awt::image::BufferedImage').new.jinit_BufferedImage_3($key.getWidth_0(), $key.getHeight_0(), $key.getType_0()));
        self;
    }
    method getKey_0() {
        return $!jf_key;
    }
    method getBufferedImage_0() {
        return $!jf_bufferedImage;
    }
    method setBufferedImage_1($bufferedImage is copy) {
        $!jf_bufferedImage = $bufferedImage;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.getClass(self).getName_0());
        $stringBuffer.append_1(' ');
        $stringBuffer.append_1(self.getKey_0().toString_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::image::cache::BufferedImageCacheable', org::allbinary::media::image::cache::BufferedImageCacheable);

