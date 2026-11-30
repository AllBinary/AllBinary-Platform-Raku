# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_BufferedImageInfoFactory;
my $jsf_BufferedImageInfoFactory__hashMap = Any;

class org::allbinary::media::image::cache::BufferedImageInfoFactory is java::lang::Object {

    submethod TWEAK() { $jci_BufferedImageInfoFactory or org::allbinary::media::image::cache::BufferedImageInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_BufferedImageInfoFactory;
        $jci_BufferedImageInfoFactory = True;
        $jsf_BufferedImageInfoFactory__hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
    }
    method jsget_hashMap() is rw { $jci_BufferedImageInfoFactory or org::allbinary::media::image::cache::BufferedImageInfoFactory.jclinit; $jsf_BufferedImageInfoFactory__hashMap }

    method initFields_BufferedImageInfoFactory() {
        self;
    }
    method jinit_BufferedImageInfoFactory_0() {
        self.jinit_Object_0();
        self.initFields_BufferedImageInfoFactory();
        self;
    }
    method getInstance_3($width is copy, $height is copy, $type is copy) {
        $jci_BufferedImageInfoFactory or org::allbinary::media::image::cache::BufferedImageInfoFactory.jclinit;
        my $stringbuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringbuffer.appendint_1($width);
        $stringbuffer.appendint_1($height);
        $stringbuffer.appendint_1($type);
        my $key = $stringbuffer.toString_0();
        my $bufferedImageInfo = $jsf_BufferedImageInfoFactory__hashMap.get_1($key);
        if ((!($bufferedImageInfo).defined)) {
            $bufferedImageInfo = JR.c('org::allbinary::media::image::cache::BufferedImageInfo').new.jinit_BufferedImageInfo_3($width, $height, $type);
            $jsf_BufferedImageInfoFactory__hashMap.put_2($key, $bufferedImageInfo);
        }
        return $bufferedImageInfo;
    }
}


JR.register('org::allbinary::media::image::cache::BufferedImageInfoFactory', org::allbinary::media::image::cache::BufferedImageInfoFactory);

