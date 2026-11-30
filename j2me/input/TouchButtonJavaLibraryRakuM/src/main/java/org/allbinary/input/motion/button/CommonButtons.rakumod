# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_CommonButtons;
my $jsf_CommonButtons__instance = Any;

class org::allbinary::input::motion::button::CommonButtons is java::lang::Object {
    has $.jf_STANDARD_BUTTON_SIZE is rw = 0;
    has $.jf_NORMAL_BUTTON is rw = Any;
    has $.jf_LARGE_BUTTON is rw = Any;

    submethod TWEAK() { $jci_CommonButtons or org::allbinary::input::motion::button::CommonButtons.jclinit; }

    method jclinit() {
        return if $jci_CommonButtons;
        $jci_CommonButtons = True;
        $jsf_CommonButtons__instance = JR.c('org::allbinary::input::motion::button::CommonButtons').new.jinit_CommonButtons_0();
    }
    method jsget_instance() is rw { $jci_CommonButtons or org::allbinary::input::motion::button::CommonButtons.jclinit; $jsf_CommonButtons__instance }

    method initFields_CommonButtons() {
        self;
    }
    method getInstance_0() {
        $jci_CommonButtons or org::allbinary::input::motion::button::CommonButtons.jclinit;
        return $jsf_CommonButtons__instance;
    }
    method jinit_CommonButtons_0() {
        self.jinit_Object_0();
        self.initFields_CommonButtons();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $commonButtonSize = 128;
        while (($commonButtonSize > 64)) {
            my $totalColumns = JR.idiv($displayInfo.getLastWidth_0(), $commonButtonSize);
            my $totalRows = JR.idiv($displayInfo.getLastHeight_0(), $commonButtonSize);
            my $max = $totalColumns;
            if (($totalRows > $max)) {
                $max = $totalRows;
            }
            if (($max > 9)) {
                last;
            }
            $commonButtonSize = JR.shr($commonButtonSize, 1);
        }
        $!jf_STANDARD_BUTTON_SIZE = $commonButtonSize;
        $!jf_NORMAL_BUTTON = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, $!jf_STANDARD_BUTTON_SIZE, $!jf_STANDARD_BUTTON_SIZE);
        $!jf_LARGE_BUTTON = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, JR.shl($!jf_STANDARD_BUTTON_SIZE, 1), JR.shl($!jf_STANDARD_BUTTON_SIZE, 1));
        self;
    }
}


JR.register('org::allbinary::input::motion::button::CommonButtons', org::allbinary::input::motion::button::CommonButtons);

