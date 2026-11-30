# Generated Code Do Not Modify
# package org.allbinary.media.image.io
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterface;
my $jci_IIOImageCacheable;

class org::allbinary::media::image::io::IIOImageCacheable is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterface {
    has $.jf_key is rw = Any;
    has $.jf_iioImage is rw = Any;

    submethod TWEAK() { $jci_IIOImageCacheable or org::allbinary::media::image::io::IIOImageCacheable.jclinit; }

    method jclinit() {
        return if $jci_IIOImageCacheable;
        $jci_IIOImageCacheable = True;
    }

    method initFields_IIOImageCacheable() {
        self;
    }
    method jinit_IIOImageCacheable_1($key is copy) {
        self.jinit_Object_0();
        self.initFields_IIOImageCacheable();
        $!jf_key = $key;
        self;
    }
    method getKey_0() {
        return $!jf_key;
    }
    method setBufferedImage_1($bufferedImage is copy) {
        self.setIioImage_1(JR.c('javax::imageio::IIOImage').new.jinit_IIOImage_3($bufferedImage, Any, Any));
    }
    method getIioImage_0() {
        return $!jf_iioImage;
    }
    method setIioImage_1($iioImage is copy) {
        $!jf_iioImage = $iioImage;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.getClass(self).getName_0());
        $stringBuffer.append_1(' Reusable IIOImage');
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::image::io::IIOImageCacheable', org::allbinary::media::image::io::IIOImageCacheable);

