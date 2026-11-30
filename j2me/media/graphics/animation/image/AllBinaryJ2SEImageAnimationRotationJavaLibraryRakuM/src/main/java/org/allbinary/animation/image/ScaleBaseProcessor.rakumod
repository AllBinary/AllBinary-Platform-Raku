# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScaleBaseProcessor;
my $jsf_ScaleBaseProcessor__instance = Any;

class org::allbinary::animation::image::ScaleBaseProcessor is java::lang::Object {

    submethod TWEAK() { $jci_ScaleBaseProcessor or org::allbinary::animation::image::ScaleBaseProcessor.jclinit; }

    method jclinit() {
        return if $jci_ScaleBaseProcessor;
        $jci_ScaleBaseProcessor = True;
        $jsf_ScaleBaseProcessor__instance = JR.c('org::allbinary::animation::image::ScaleBaseProcessor').new.jinit_ScaleBaseProcessor_0();
    }
    method jsget_instance() is rw { $jci_ScaleBaseProcessor or org::allbinary::animation::image::ScaleBaseProcessor.jclinit; $jsf_ScaleBaseProcessor__instance }

    method initFields_ScaleBaseProcessor() {
        self;
    }

    method jinit_ScaleBaseProcessor_0() {
        self.jinit_Object_0();
        self.initFields_ScaleBaseProcessor();
        self;
    }
    method getInstance_0() {
        $jci_ScaleBaseProcessor or org::allbinary::animation::image::ScaleBaseProcessor.jclinit;
        return $jsf_ScaleBaseProcessor__instance;
    }
    method update_8($originalImage is copy, $originalImageArray is copy, $imageToShowArray is copy, $index is copy, $scaleX is copy, $scaleY is copy, $maxScaleX is copy, $maxScaleY is copy) {
    }
}


JR.register('org::allbinary::animation::image::ScaleBaseProcessor', org::allbinary::animation::image::ScaleBaseProcessor);

