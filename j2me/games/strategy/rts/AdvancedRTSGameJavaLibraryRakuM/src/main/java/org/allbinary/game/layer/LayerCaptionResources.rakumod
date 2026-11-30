# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerCaptionResources;
my $jsf_LayerCaptionResources__instance = Any;

class org::allbinary::game::layer::LayerCaptionResources is java::lang::Object {
    has $.jf_RESOURCE is rw = Any;

    submethod TWEAK() { $jci_LayerCaptionResources or org::allbinary::game::layer::LayerCaptionResources.jclinit; }

    method jclinit() {
        return if $jci_LayerCaptionResources;
        $jci_LayerCaptionResources = True;
        $jsf_LayerCaptionResources__instance = JR.c('org::allbinary::game::layer::LayerCaptionResources').new.jinit_LayerCaptionResources_0();
    }
    method jsget_instance() is rw { $jci_LayerCaptionResources or org::allbinary::game::layer::LayerCaptionResources.jclinit; $jsf_LayerCaptionResources__instance }

    method initFields_LayerCaptionResources() {
        $!jf_RESOURCE = '/unit_message_bubbled_box.png';
        self;
    }
    method getInstance_0() {
        $jci_LayerCaptionResources or org::allbinary::game::layer::LayerCaptionResources.jclinit;
        return $jsf_LayerCaptionResources__instance;
    }
    method jinit_LayerCaptionResources_0() {
        self.jinit_Object_0();
        self.initFields_LayerCaptionResources();
        self;
    }
}


JR.register('org::allbinary::game::layer::LayerCaptionResources', org::allbinary::game::layer::LayerCaptionResources);

