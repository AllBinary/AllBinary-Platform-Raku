# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_RTSScrollSelectionFormFactory;

class org::allbinary::game::layer::RTSScrollSelectionFormFactory is java::lang::Object {

    submethod TWEAK() { $jci_RTSScrollSelectionFormFactory or org::allbinary::game::layer::RTSScrollSelectionFormFactory.jclinit; }

    method jclinit() {
        return if $jci_RTSScrollSelectionFormFactory;
        $jci_RTSScrollSelectionFormFactory = True;
    }

    method initFields_RTSScrollSelectionFormFactory() {
        self;
    }

    method jinit_RTSScrollSelectionFormFactory_0() {
        self.jinit_Object_0();
        self.initFields_RTSScrollSelectionFormFactory();
        self;
    }
    method getInstance_2($formLabel is copy, $items is copy) {
        $jci_RTSScrollSelectionFormFactory or org::allbinary::game::layer::RTSScrollSelectionFormFactory.jclinit;
        my $basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        my $touchButtonLocationHelper = JR.c('org::allbinary::input::motion::button::TouchButtonLocationHelper').new.jinit_TouchButtonLocationHelper_0();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $menuX = JR.i32(JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0().jf_STANDARD_BUTTON_SIZE + $touchButtonLocationHelper.getColumnsRemainderHalf_0());
        my $width = JR.i32($displayInfo.getLastWidth_0() - (JR.i32($menuX * 2)));
        my $menuRectangle = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($menuX, 16), $width, JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0().jf_STANDARD_BUTTON_SIZE);
        return JR.c('org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm').createForm_7($formLabel, $items, $menuRectangle, JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0().jf_HORIZONTAL_FORM, 0, $basicColorFactory.jf_BLACK, $basicColorFactory.jf_WHITE);
    }
}


JR.register('org::allbinary::game::layer::RTSScrollSelectionFormFactory', org::allbinary::game::layer::RTSScrollSelectionFormFactory);

