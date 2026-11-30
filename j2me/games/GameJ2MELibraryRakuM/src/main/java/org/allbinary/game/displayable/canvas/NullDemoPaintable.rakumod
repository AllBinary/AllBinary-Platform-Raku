# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::DemoPaintableInterface;
my $jci_NullDemoPaintable;
my $jsf_NullDemoPaintable__NULL_DEMO_PAINTABLE = Any;

class org::allbinary::game::displayable::canvas::NullDemoPaintable is java::lang::Object does org::allbinary::game::displayable::canvas::DemoPaintableInterface {

    submethod TWEAK() { $jci_NullDemoPaintable or org::allbinary::game::displayable::canvas::NullDemoPaintable.jclinit; }

    method jclinit() {
        return if $jci_NullDemoPaintable;
        $jci_NullDemoPaintable = True;
        $jsf_NullDemoPaintable__NULL_DEMO_PAINTABLE = JR.c('org::allbinary::game::displayable::canvas::NullDemoPaintable').new.jinit_NullDemoPaintable_0();
    }
    method jsget_NULL_DEMO_PAINTABLE() is rw { $jci_NullDemoPaintable or org::allbinary::game::displayable::canvas::NullDemoPaintable.jclinit; $jsf_NullDemoPaintable__NULL_DEMO_PAINTABLE }

    method initFields_NullDemoPaintable() {
        self;
    }

    method jinit_NullDemoPaintable_0() {
        self.jinit_Object_0();
        self.initFields_NullDemoPaintable();
        self;
    }
    method showGamePaintable_0() {
    }
}


JR.register('org::allbinary::game::displayable::canvas::NullDemoPaintable', org::allbinary::game::displayable::canvas::NullDemoPaintable);

