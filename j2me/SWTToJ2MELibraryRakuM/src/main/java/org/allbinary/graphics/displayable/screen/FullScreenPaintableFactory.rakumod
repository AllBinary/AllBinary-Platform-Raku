# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
use v6.d;
need JR;
need java::lang::Object;
my $jci_FullScreenPaintableFactory;
my $jsf_FullScreenPaintableFactory__instance = Any;

class org::allbinary::graphics::displayable::screen::FullScreenPaintableFactory is java::lang::Object {
    has $.jf_paintable is rw = Any;

    submethod TWEAK() { $jci_FullScreenPaintableFactory or org::allbinary::graphics::displayable::screen::FullScreenPaintableFactory.jclinit; }

    method jclinit() {
        return if $jci_FullScreenPaintableFactory;
        $jci_FullScreenPaintableFactory = True;
        $jsf_FullScreenPaintableFactory__instance = JR.c('org::allbinary::graphics::displayable::screen::FullScreenPaintableFactory').new.jinit_FullScreenPaintableFactory_0();
    }
    method jsget_instance() is rw { $jci_FullScreenPaintableFactory or org::allbinary::graphics::displayable::screen::FullScreenPaintableFactory.jclinit; $jsf_FullScreenPaintableFactory__instance }

    method initFields_FullScreenPaintableFactory() {
        $!jf_paintable = JR.c('org::allbinary::game::paint::FullScreenPaintable').getInstance_0();
        self;
    }

    method jinit_FullScreenPaintableFactory_0() {
        self.jinit_Object_0();
        self.initFields_FullScreenPaintableFactory();
        self;
    }
    method getInstance_0() {
        $jci_FullScreenPaintableFactory or org::allbinary::graphics::displayable::screen::FullScreenPaintableFactory.jclinit;
        return $jsf_FullScreenPaintableFactory__instance;
    }
}


JR.register('org::allbinary::graphics::displayable::screen::FullScreenPaintableFactory', org::allbinary::graphics::displayable::screen::FullScreenPaintableFactory);

