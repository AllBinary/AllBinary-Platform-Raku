# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_FormUtil;
my $jsf_FormUtil__instance = Any;

class org::allbinary::game::displayable::canvas::FormUtil is java::lang::Object {

    submethod TWEAK() { $jci_FormUtil or org::allbinary::game::displayable::canvas::FormUtil.jclinit; }

    method jclinit() {
        return if $jci_FormUtil;
        $jci_FormUtil = True;
        $jsf_FormUtil__instance = JR.c('org::allbinary::game::displayable::canvas::FormUtil').new.jinit_FormUtil_0();
    }
    method jsget_instance() is rw { $jci_FormUtil or org::allbinary::game::displayable::canvas::FormUtil.jclinit; $jsf_FormUtil__instance }

    method initFields_FormUtil() {
        self;
    }

    method jinit_FormUtil_0() {
        self.jinit_Object_0();
        self.initFields_FormUtil();
        self;
    }
    method getInstance_0() {
        $jci_FormUtil or org::allbinary::game::displayable::canvas::FormUtil.jclinit;
        return $jsf_FormUtil__instance;
    }
    method createFormRectangle_0() {
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        my $rectangle = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3($pointFactory.createXY_2(30, 10), JR.i32($displayInfo.getLastWidth_0() - 30), JR.i32($displayInfo.getLastHeight_0() - 35));
        return $rectangle;
    }
}


JR.register('org::allbinary::game::displayable::canvas::FormUtil', org::allbinary::game::displayable::canvas::FormUtil);

