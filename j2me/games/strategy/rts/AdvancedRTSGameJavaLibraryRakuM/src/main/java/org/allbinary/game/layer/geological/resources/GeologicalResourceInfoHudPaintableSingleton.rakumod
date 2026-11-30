# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeologicalResourceInfoHudPaintableSingleton;
my $jsf_GeologicalResourceInfoHudPaintableSingleton__instance = Any;

class org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintableSingleton is java::lang::Object {

    submethod TWEAK() { $jci_GeologicalResourceInfoHudPaintableSingleton or org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintableSingleton.jclinit; }

    method jclinit() {
        return if $jci_GeologicalResourceInfoHudPaintableSingleton;
        $jci_GeologicalResourceInfoHudPaintableSingleton = True;
        $jsf_GeologicalResourceInfoHudPaintableSingleton__instance = JR.c('org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintable').new.jinit_GeologicalResourceInfoHudPaintable_0();
    }
    method jsget_instance() is rw { $jci_GeologicalResourceInfoHudPaintableSingleton or org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintableSingleton.jclinit; $jsf_GeologicalResourceInfoHudPaintableSingleton__instance }

    method initFields_GeologicalResourceInfoHudPaintableSingleton() {
        self;
    }

    method jinit_GeologicalResourceInfoHudPaintableSingleton_0() {
        self.jinit_Object_0();
        self.initFields_GeologicalResourceInfoHudPaintableSingleton();
        self;
    }
    method getInstance_0() {
        $jci_GeologicalResourceInfoHudPaintableSingleton or org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintableSingleton.jclinit;
        return $jsf_GeologicalResourceInfoHudPaintableSingleton__instance;
    }
}


JR.register('org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintableSingleton', org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintableSingleton);

