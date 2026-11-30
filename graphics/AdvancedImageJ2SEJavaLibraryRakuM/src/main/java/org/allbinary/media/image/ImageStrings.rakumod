# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageStrings;
my $jsf_ImageStrings__instance = Any;

class org::allbinary::media::image::ImageStrings is java::lang::Object {
    has $.jf_PNG is rw = Any;
    has $.jf_PNG_EXTENSION is rw = Any;

    submethod TWEAK() { $jci_ImageStrings or org::allbinary::media::image::ImageStrings.jclinit; }

    method jclinit() {
        return if $jci_ImageStrings;
        $jci_ImageStrings = True;
        $jsf_ImageStrings__instance = JR.c('org::allbinary::media::image::ImageStrings').new.jinit_ImageStrings_0();
    }
    method jsget_instance() is rw { $jci_ImageStrings or org::allbinary::media::image::ImageStrings.jclinit; $jsf_ImageStrings__instance }

    method initFields_ImageStrings() {
        $!jf_PNG = 'PNG';
        $!jf_PNG_EXTENSION = '.png';
        self;
    }

    method jinit_ImageStrings_0() {
        self.jinit_Object_0();
        self.initFields_ImageStrings();
        self;
    }
    method getInstance_0() {
        $jci_ImageStrings or org::allbinary::media::image::ImageStrings.jclinit;
        return $jsf_ImageStrings__instance;
    }
}


JR.register('org::allbinary::media::image::ImageStrings', org::allbinary::media::image::ImageStrings);

