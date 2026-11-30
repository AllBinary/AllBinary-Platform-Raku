# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageTypeUtil;
my $jsf_ImageTypeUtil__SINGLETON = Any;

class org::allbinary::image::ImageTypeUtil is java::lang::Object {
    has $.jf_PNG is rw = Any;
    has $.jf_JPG is rw = Any;
    has $.jf_GIF is rw = Any;
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_ImageTypeUtil or org::allbinary::image::ImageTypeUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageTypeUtil;
        $jci_ImageTypeUtil = True;
        $jsf_ImageTypeUtil__SINGLETON = JR.c('org::allbinary::image::ImageTypeUtil').new.jinit_ImageTypeUtil_0();
    }
    method jsget_SINGLETON() is rw { $jci_ImageTypeUtil or org::allbinary::image::ImageTypeUtil.jclinit; $jsf_ImageTypeUtil__SINGLETON }

    method initFields_ImageTypeUtil() {
        $!jf_PNG = 'png';
        $!jf_JPG = 'jpg';
        $!jf_GIF = 'gif';
        $!jf_list = JR.c('org::allbinary::image::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_ImageTypeUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageTypeUtil();
        $!jf_list.add_1($!jf_JPG);
        $!jf_list.add_1($!jf_GIF);
        $!jf_list.add_1($!jf_PNG);
        self;
    }
    method isSupported_1($mediaFileType is copy) {
        $mediaFileType = $mediaFileType.toLowerCase_0();
        {
            my $index = JR.i32($!jf_list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $name = $!jf_list.jf_objectArray[$index];
            if (($mediaFileType.compareTo_1($name) == 0)) {
                return True;
            }
        }
        }
        return False;
    }
    method getInstance_0() {
        $jci_ImageTypeUtil or org::allbinary::image::ImageTypeUtil.jclinit;
        return $jsf_ImageTypeUtil__SINGLETON;
    }
}


JR.register('org::allbinary::image::ImageTypeUtil', org::allbinary::image::ImageTypeUtil);

