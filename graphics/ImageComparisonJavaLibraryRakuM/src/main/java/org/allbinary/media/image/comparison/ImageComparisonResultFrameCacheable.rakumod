# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterface;
my $jci_ImageComparisonResultFrameCacheable;

class org::allbinary::media::image::comparison::ImageComparisonResultFrameCacheable is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterface {
    has $.jf_frame is rw = Any;
    has $.jf_imageComparisonResult is rw = Any;

    submethod TWEAK() { $jci_ImageComparisonResultFrameCacheable or org::allbinary::media::image::comparison::ImageComparisonResultFrameCacheable.jclinit; }

    method jclinit() {
        return if $jci_ImageComparisonResultFrameCacheable;
        $jci_ImageComparisonResultFrameCacheable = True;
    }

    method initFields_ImageComparisonResultFrameCacheable() {
        self;
    }
    method jinit_ImageComparisonResultFrameCacheable_2($imageComparisonResult is copy, $frame is copy) {
        self.jinit_Object_0();
        self.initFields_ImageComparisonResultFrameCacheable();
        self.setImageComparisonResult_1($imageComparisonResult);
        $!jf_frame = $frame;
        self;
    }
    method getKey_0() {
        return $!jf_frame;
    }
    method getFrame_0() {
        return $!jf_frame;
    }
    method setFrame_1($frame is copy) {
        $!jf_frame = $frame;
    }
    method getImageComparisonResult_0() {
        return $!jf_imageComparisonResult;
    }
    method setImageComparisonResult_1($imageComparisonResult is copy) {
        $!jf_imageComparisonResult = $imageComparisonResult;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.getClass(self).getName_0());
        $stringBuffer.append_1(' Frame: ');
        $stringBuffer.appendlong_1(self.getFrame_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::image::comparison::ImageComparisonResultFrameCacheable', org::allbinary::media::image::comparison::ImageComparisonResultFrameCacheable);

