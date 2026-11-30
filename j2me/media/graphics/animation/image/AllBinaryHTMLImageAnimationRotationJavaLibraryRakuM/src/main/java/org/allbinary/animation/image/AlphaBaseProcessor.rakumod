# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_AlphaBaseProcessor;
my $jsf_AlphaBaseProcessor__instance = Any;

class org::allbinary::animation::image::AlphaBaseProcessor is java::lang::Object {

    submethod TWEAK() { $jci_AlphaBaseProcessor or org::allbinary::animation::image::AlphaBaseProcessor.jclinit; }

    method jclinit() {
        return if $jci_AlphaBaseProcessor;
        $jci_AlphaBaseProcessor = True;
        $jsf_AlphaBaseProcessor__instance = JR.c('org::allbinary::animation::image::AlphaBaseProcessor').new.jinit_AlphaBaseProcessor_0();
    }
    method jsget_instance() is rw { $jci_AlphaBaseProcessor or org::allbinary::animation::image::AlphaBaseProcessor.jclinit; $jsf_AlphaBaseProcessor__instance }

    method initFields_AlphaBaseProcessor() {
        self;
    }

    method jinit_AlphaBaseProcessor_0() {
        self.jinit_Object_0();
        self.initFields_AlphaBaseProcessor();
        self;
    }
    method getInstance_0() {
        $jci_AlphaBaseProcessor or org::allbinary::animation::image::AlphaBaseProcessor.jclinit;
        return $jsf_AlphaBaseProcessor__instance;
    }
    method setAlpha_4($imageModifierUtil is copy, $originalImage is copy, $imageToShow is copy, $alpha is copy) {
    }
}


JR.register('org::allbinary::animation::image::AlphaBaseProcessor', org::allbinary::animation::image::AlphaBaseProcessor);

