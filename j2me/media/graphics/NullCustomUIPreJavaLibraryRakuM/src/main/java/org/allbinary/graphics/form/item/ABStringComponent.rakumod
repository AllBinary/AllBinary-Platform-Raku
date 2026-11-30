# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ABStringComponent;
my $jsf_ABStringComponent__NULL_STRING_COMPONENT = Any;

class org::allbinary::graphics::form::item::ABStringComponent is java::lang::Object {

    submethod TWEAK() { $jci_ABStringComponent or org::allbinary::graphics::form::item::ABStringComponent.jclinit; }

    method jclinit() {
        return if $jci_ABStringComponent;
        $jci_ABStringComponent = True;
        $jsf_ABStringComponent__NULL_STRING_COMPONENT = JR.c('org::allbinary::graphics::form::item::ABStringComponent').new.jinit_ABStringComponent_2(JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
    }
    method jsget_NULL_STRING_COMPONENT() is rw { $jci_ABStringComponent or org::allbinary::graphics::form::item::ABStringComponent.jclinit; $jsf_ABStringComponent__NULL_STRING_COMPONENT }

    method initFields_ABStringComponent() {
        self;
    }
    method getBackgroundBasicColor_0() {
        return JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
    }
    method jinit_ABStringComponent_2($backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_Object_0();
        self.initFields_ABStringComponent();
        self;
    }
    method getForegroundBasicColor_0() {
        return JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
    }
    method setForegroundBasicColor_1($foregroundBasicColor is copy) {
    }
}


JR.register('org::allbinary::graphics::form::item::ABStringComponent', org::allbinary::graphics::form::item::ABStringComponent);

