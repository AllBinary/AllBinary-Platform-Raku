# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ModifierBaseProcessor;
my $jci_AlphaProcessor;
my $jsf_AlphaProcessor__instanceC = Any;

class org::allbinary::animation::image::AlphaProcessor is org::allbinary::animation::image::ModifierBaseProcessor {

    submethod TWEAK() { $jci_AlphaProcessor or org::allbinary::animation::image::AlphaProcessor.jclinit; }

    method jclinit() {
        return if $jci_AlphaProcessor;
        $jci_AlphaProcessor = True;
        org::allbinary::animation::image::ModifierBaseProcessor.jclinit;
        $jsf_AlphaProcessor__instanceC = JR.c('org::allbinary::animation::image::AlphaProcessor').new.jinit_AlphaProcessor_0();
    }
    method jsget_instanceC() is rw { $jci_AlphaProcessor or org::allbinary::animation::image::AlphaProcessor.jclinit; $jsf_AlphaProcessor__instanceC }

    method initFields_AlphaProcessor() {
        self;
    }

    method jinit_AlphaProcessor_0() {
        self.jinit_ModifierBaseProcessor_0();
        self.initFields_AlphaProcessor();
        self;
    }
    method getInstance_0() {
        $jci_AlphaProcessor or org::allbinary::animation::image::AlphaProcessor.jclinit;
        return $jsf_AlphaProcessor__instanceC;
    }
    method updateAlpha_5($imageModifierUtil is copy, $originalImage is copy, $imageToShow is copy, $index is copy, $alpha is copy) {
        $imageModifierUtil.setAlpha_4($originalImage, $imageToShow, $index, $alpha);
    }
}


JR.register('org::allbinary::animation::image::AlphaProcessor', org::allbinary::animation::image::AlphaProcessor);

