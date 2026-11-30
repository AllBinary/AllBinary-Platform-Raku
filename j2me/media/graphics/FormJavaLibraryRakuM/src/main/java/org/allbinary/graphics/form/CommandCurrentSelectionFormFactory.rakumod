# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_CommandCurrentSelectionFormFactory;

class org::allbinary::graphics::form::CommandCurrentSelectionFormFactory is java::lang::Object {

    submethod TWEAK() { $jci_CommandCurrentSelectionFormFactory or org::allbinary::graphics::form::CommandCurrentSelectionFormFactory.jclinit; }

    method jclinit() {
        return if $jci_CommandCurrentSelectionFormFactory;
        $jci_CommandCurrentSelectionFormFactory = True;
    }

    method initFields_CommandCurrentSelectionFormFactory() {
        self;
    }

    method jinit_CommandCurrentSelectionFormFactory_0() {
        self.jinit_Object_0();
        self.initFields_CommandCurrentSelectionFormFactory();
        self;
    }
    method getInstance_8($title is copy, $items is copy, $rectangle is copy, $formType is copy, $border is copy, $moveForSmallScreen is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        $jci_CommandCurrentSelectionFormFactory or org::allbinary::graphics::form::CommandCurrentSelectionFormFactory.jclinit;
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::TouchFeatureFactory').getInstance_0().jf_TOUCH_ENABLED)) {
            my $scrollSelectionForm = JR.c('org::allbinary::graphics::form::CommandCurrentSelectionForm').new.jinit_CommandCurrentSelectionForm_6($title, $items, $border, $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor);
            $scrollSelectionForm.init_2($rectangle, $formType);
            return $scrollSelectionForm;
        } else {
            return JR.c('org::allbinary::graphics::form::ScrollSelectionFormNoneFactory').getInstance_0();
        }
    }
}


JR.register('org::allbinary::graphics::form::CommandCurrentSelectionFormFactory', org::allbinary::graphics::form::CommandCurrentSelectionFormFactory);

