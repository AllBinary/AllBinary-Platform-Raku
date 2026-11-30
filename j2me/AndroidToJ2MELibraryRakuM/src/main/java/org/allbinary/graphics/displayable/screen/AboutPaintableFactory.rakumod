# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
use v6.d;
need JR;
need java::lang::Object;
my $jci_AboutPaintableFactory;
my $jsf_AboutPaintableFactory__instance = Any;

class org::allbinary::graphics::displayable::screen::AboutPaintableFactory is java::lang::Object {
    has $.jf_paintableArray is rw = Any;

    submethod TWEAK() { $jci_AboutPaintableFactory or org::allbinary::graphics::displayable::screen::AboutPaintableFactory.jclinit; }

    method jclinit() {
        return if $jci_AboutPaintableFactory;
        $jci_AboutPaintableFactory = True;
        $jsf_AboutPaintableFactory__instance = JR.c('org::allbinary::graphics::displayable::screen::AboutPaintableFactory').new.jinit_AboutPaintableFactory_0();
    }
    method jsget_instance() is rw { $jci_AboutPaintableFactory or org::allbinary::graphics::displayable::screen::AboutPaintableFactory.jclinit; $jsf_AboutPaintableFactory__instance }

    method initFields_AboutPaintableFactory() {
        $!jf_paintableArray = [JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0(),];
        self;
    }

    method jinit_AboutPaintableFactory_0() {
        self.jinit_Object_0();
        self.initFields_AboutPaintableFactory();
        self;
    }
    method getInstance_0() {
        $jci_AboutPaintableFactory or org::allbinary::graphics::displayable::screen::AboutPaintableFactory.jclinit;
        return $jsf_AboutPaintableFactory__instance;
    }
}


JR.register('org::allbinary::graphics::displayable::screen::AboutPaintableFactory', org::allbinary::graphics::displayable::screen::AboutPaintableFactory);

