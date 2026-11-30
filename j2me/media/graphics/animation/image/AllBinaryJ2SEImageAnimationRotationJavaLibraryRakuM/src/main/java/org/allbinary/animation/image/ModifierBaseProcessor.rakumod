# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ModifierBaseProcessor;
my $jsf_ModifierBaseProcessor__instance = Any;

class org::allbinary::animation::image::ModifierBaseProcessor is java::lang::Object {

    submethod TWEAK() { $jci_ModifierBaseProcessor or org::allbinary::animation::image::ModifierBaseProcessor.jclinit; }

    method jclinit() {
        return if $jci_ModifierBaseProcessor;
        $jci_ModifierBaseProcessor = True;
        $jsf_ModifierBaseProcessor__instance = JR.c('org::allbinary::animation::image::ModifierBaseProcessor').new.jinit_ModifierBaseProcessor_0();
    }
    method jsget_instance() is rw { $jci_ModifierBaseProcessor or org::allbinary::animation::image::ModifierBaseProcessor.jclinit; $jsf_ModifierBaseProcessor__instance }

    method initFields_ModifierBaseProcessor() {
        self;
    }

    method jinit_ModifierBaseProcessor_0() {
        self.jinit_Object_0();
        self.initFields_ModifierBaseProcessor();
        self;
    }
    method getInstance_0() {
        $jci_ModifierBaseProcessor or org::allbinary::animation::image::ModifierBaseProcessor.jclinit;
        return $jsf_ModifierBaseProcessor__instance;
    }
    method updateColor_5($imageModifierUtil is copy, $originalImage is copy, $imageToShow is copy, $index is copy, $basicColor is copy) {
    }
    method updateAlpha_5($imageModifierUtil is copy, $originalImage is copy, $imageToShow is copy, $index is copy, $alpha is copy) {
    }
}


JR.register('org::allbinary::animation::image::ModifierBaseProcessor', org::allbinary::animation::image::ModifierBaseProcessor);

