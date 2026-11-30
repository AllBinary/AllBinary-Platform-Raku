# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_BufferedImageInfo;

class org::allbinary::media::image::cache::BufferedImageInfo is java::lang::Object {
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;
    has $.jf_type is rw = 0;

    submethod TWEAK() { $jci_BufferedImageInfo or org::allbinary::media::image::cache::BufferedImageInfo.jclinit; }

    method jclinit() {
        return if $jci_BufferedImageInfo;
        $jci_BufferedImageInfo = True;
    }

    method initFields_BufferedImageInfo() {
        self;
    }
    method jinit_BufferedImageInfo_3($width is copy, $height is copy, $type is copy) {
        self.jinit_Object_0();
        self.initFields_BufferedImageInfo();
        $!jf_width = $width;
        $!jf_height = $height;
        $!jf_type = $type;
        self;
    }
    method getWidth_0() {
        return $!jf_width;
    }
    method setWidth_1($width is copy) {
        $!jf_width = $width;
    }
    method getHeight_0() {
        return $!jf_height;
    }
    method setHeight_1($height is copy) {
        $!jf_height = $height;
    }
    method getType_0() {
        return $!jf_type;
    }
    method setType_1($type is copy) {
        $!jf_type = $type;
    }
    method toString_0() {
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('BufferedImageInfo -');
        $stringBuffer.append_1($commonLabels.jf_WIDTH_LABEL);
        $stringBuffer.appendint_1(self.getWidth_0());
        $stringBuffer.append_1($commonLabels.jf_HEIGHT_LABEL);
        $stringBuffer.appendint_1(self.getHeight_0());
        $stringBuffer.append_1(' Type: ');
        $stringBuffer.appendint_1(self.getType_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::image::cache::BufferedImageInfo', org::allbinary::media::image::cache::BufferedImageInfo);

