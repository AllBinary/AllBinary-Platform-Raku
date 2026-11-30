# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ModifierBaseProcessor;
my $jci_ChangeColorProcessor;
my $jsf_ChangeColorProcessor__instanceC = Any;

class org::allbinary::animation::image::ChangeColorProcessor is org::allbinary::animation::image::ModifierBaseProcessor {

    submethod TWEAK() { $jci_ChangeColorProcessor or org::allbinary::animation::image::ChangeColorProcessor.jclinit; }

    method jclinit() {
        return if $jci_ChangeColorProcessor;
        $jci_ChangeColorProcessor = True;
        org::allbinary::animation::image::ModifierBaseProcessor.jclinit;
        $jsf_ChangeColorProcessor__instanceC = JR.c('org::allbinary::animation::image::ChangeColorProcessor').new.jinit_ChangeColorProcessor_0();
    }
    method jsget_instanceC() is rw { $jci_ChangeColorProcessor or org::allbinary::animation::image::ChangeColorProcessor.jclinit; $jsf_ChangeColorProcessor__instanceC }

    method initFields_ChangeColorProcessor() {
        self;
    }

    method jinit_ChangeColorProcessor_0() {
        self.jinit_ModifierBaseProcessor_0();
        self.initFields_ChangeColorProcessor();
        self;
    }
    method getInstance_0() {
        $jci_ChangeColorProcessor or org::allbinary::animation::image::ChangeColorProcessor.jclinit;
        return $jsf_ChangeColorProcessor__instanceC;
    }
    method updateColor_5($imageModifierUtil is copy, $originalImage is copy, $imageToShow is copy, $index is copy, $basicColor is copy) {
        $imageModifierUtil.changeColor_4($originalImage, $imageToShow, $index, $basicColor);
    }
}


JR.register('org::allbinary::animation::image::ChangeColorProcessor', org::allbinary::animation::image::ChangeColorProcessor);

