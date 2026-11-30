# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_CanvasUtil;

class org::allbinary::game::displayable::canvas::CanvasUtil is java::lang::Object {

    submethod TWEAK() { $jci_CanvasUtil or org::allbinary::game::displayable::canvas::CanvasUtil.jclinit; }

    method jclinit() {
        return if $jci_CanvasUtil;
        $jci_CanvasUtil = True;
    }

    method initFields_CanvasUtil() {
        self;
    }
    method jinit_CanvasUtil_0() {
        self.jinit_Object_0();
        self.initFields_CanvasUtil();
        self;
    }
    method getKeyName_1($key is copy) {
        $jci_CanvasUtil or org::allbinary::game::displayable::canvas::CanvasUtil.jclinit;
        my $commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
        if ((JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_UP))) {
            return $commonPhoneStrings.jf_UP;
        } elsif ((JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN))) {
            return $commonPhoneStrings.jf_DOWN;
        } elsif ((JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT))) {
            return $commonPhoneStrings.jf_RIGHT;
        } elsif ((JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT))) {
            return $commonPhoneStrings.jf_LEFT;
        } elsif ((JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_FIRE))) {
            return $commonPhoneStrings.jf_FIRE;
        }
        return 'UNKNOWN KEY';
    }
}


JR.register('org::allbinary::game::displayable::canvas::CanvasUtil', org::allbinary::game::displayable::canvas::CanvasUtil);

