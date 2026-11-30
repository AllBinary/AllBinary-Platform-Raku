# Generated Code Do Not Modify
# package org.allbinary.animation.caption
use v6.d;
need JR;
need java::lang::Object;
my $jci_CaptionResources;
my $jsf_CaptionResources__RESOURCE = '/character_message_bubbled_box.png';

class org::allbinary::animation::caption::CaptionResources is java::lang::Object {

    submethod TWEAK() { $jci_CaptionResources or org::allbinary::animation::caption::CaptionResources.jclinit; }

    method jclinit() {
        return if $jci_CaptionResources;
        $jci_CaptionResources = True;
    }
    method jsget_RESOURCE() is rw { $jci_CaptionResources or org::allbinary::animation::caption::CaptionResources.jclinit; $jsf_CaptionResources__RESOURCE }

    method initFields_CaptionResources() {
        self;
    }

    method jinit_CaptionResources_0() {
        self.jinit_Object_0();
        self.initFields_CaptionResources();
        self;
    }
}


JR.register('org::allbinary::animation::caption::CaptionResources', org::allbinary::animation::caption::CaptionResources);

