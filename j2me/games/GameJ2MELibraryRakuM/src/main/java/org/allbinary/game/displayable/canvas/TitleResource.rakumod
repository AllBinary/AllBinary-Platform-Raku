# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_TitleResource;
my $jsf_TitleResource__RESOURCE_TITLE = '/title_sprite_100_by_100.png';

class org::allbinary::game::displayable::canvas::TitleResource is java::lang::Object {

    submethod TWEAK() { $jci_TitleResource or org::allbinary::game::displayable::canvas::TitleResource.jclinit; }

    method jclinit() {
        return if $jci_TitleResource;
        $jci_TitleResource = True;
    }
    method jsget_RESOURCE_TITLE() is rw { $jci_TitleResource or org::allbinary::game::displayable::canvas::TitleResource.jclinit; $jsf_TitleResource__RESOURCE_TITLE }

    method initFields_TitleResource() {
        self;
    }

    method jinit_TitleResource_0() {
        self.jinit_Object_0();
        self.initFields_TitleResource();
        self;
    }
}


JR.register('org::allbinary::game::displayable::canvas::TitleResource', org::allbinary::game::displayable::canvas::TitleResource);

