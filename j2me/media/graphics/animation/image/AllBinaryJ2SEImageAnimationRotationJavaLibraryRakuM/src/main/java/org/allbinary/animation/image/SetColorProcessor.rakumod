# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ModifierBaseProcessor;
my $jci_SetColorProcessor;
my $jsf_SetColorProcessor__instanceC = Any;

class org::allbinary::animation::image::SetColorProcessor is org::allbinary::animation::image::ModifierBaseProcessor {

    submethod TWEAK() { $jci_SetColorProcessor or org::allbinary::animation::image::SetColorProcessor.jclinit; }

    method jclinit() {
        return if $jci_SetColorProcessor;
        $jci_SetColorProcessor = True;
        org::allbinary::animation::image::ModifierBaseProcessor.jclinit;
        $jsf_SetColorProcessor__instanceC = JR.c('org::allbinary::animation::image::SetColorProcessor').new.jinit_SetColorProcessor_0();
    }
    method jsget_instanceC() is rw { $jci_SetColorProcessor or org::allbinary::animation::image::SetColorProcessor.jclinit; $jsf_SetColorProcessor__instanceC }

    method initFields_SetColorProcessor() {
        self;
    }

    method jinit_SetColorProcessor_0() {
        self.jinit_ModifierBaseProcessor_0();
        self.initFields_SetColorProcessor();
        self;
    }
    method getInstance_0() {
        $jci_SetColorProcessor or org::allbinary::animation::image::SetColorProcessor.jclinit;
        return $jsf_SetColorProcessor__instanceC;
    }
    method updateColor_5($imageModifierUtil is copy, $originalImage is copy, $imageToShow is copy, $index is copy, $basicColor is copy) {
        $imageModifierUtil.setColor_4($originalImage, $imageToShow, $index, $basicColor);
    }
}


JR.register('org::allbinary::animation::image::SetColorProcessor', org::allbinary::animation::image::SetColorProcessor);

