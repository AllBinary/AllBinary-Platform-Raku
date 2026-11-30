# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterface;
my $jci_BufferedImageFrameCacheable;

class org::allbinary::media::image::cache::BufferedImageFrameCacheable is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterface {
    has $.jf_frame is rw = Any;
    has $.jf_bufferedImage is rw = Any;

    submethod TWEAK() { $jci_BufferedImageFrameCacheable or org::allbinary::media::image::cache::BufferedImageFrameCacheable.jclinit; }

    method jclinit() {
        return if $jci_BufferedImageFrameCacheable;
        $jci_BufferedImageFrameCacheable = True;
    }

    method initFields_BufferedImageFrameCacheable() {
        self;
    }
    method jinit_BufferedImageFrameCacheable_2($bufferedImage is copy, $frame is copy) {
        self.jinit_Object_0();
        self.initFields_BufferedImageFrameCacheable();
        $!jf_frame = $frame;
        self.setBufferedImage_1($bufferedImage);
        self;
    }
    method getKey_0() {
        return $!jf_frame;
    }
    method getBufferedImage_0() {
        return $!jf_bufferedImage;
    }
    method setBufferedImage_1($bufferedImage is copy) {
        $!jf_bufferedImage = $bufferedImage;
    }
    method getFrame_0() {
        return $!jf_frame;
    }
    method setFrame_1($frame is copy) {
        $!jf_frame = $frame;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.getClass(self).getName_0());
        $stringBuffer.append_1(' Frame: ');
        $stringBuffer.appendlong_1(self.getFrame_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::image::cache::BufferedImageFrameCacheable', org::allbinary::media::image::cache::BufferedImageFrameCacheable);

