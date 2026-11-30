# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::Canvas;
my $jci_NullDisplayable;
my $jsf_NullDisplayable__SINGLETON = Any;

class org::allbinary::game::displayable::canvas::NullDisplayable is javax::microedition::lcdui::Canvas {
    has $.jf_baseGameStatistics is rw = Any;

    submethod TWEAK() { $jci_NullDisplayable or org::allbinary::game::displayable::canvas::NullDisplayable.jclinit; }

    method jclinit() {
        return if $jci_NullDisplayable;
        $jci_NullDisplayable = True;
        javax::microedition::lcdui::Canvas.jclinit;
        $jsf_NullDisplayable__SINGLETON = JR.c('org::allbinary::game::displayable::canvas::NullDisplayable').new.jinit_NullDisplayable_0();
    }
    method jsget_SINGLETON() is rw { $jci_NullDisplayable or org::allbinary::game::displayable::canvas::NullDisplayable.jclinit; $jsf_NullDisplayable__SINGLETON }

    method initFields_NullDisplayable() {
        $!jf_baseGameStatistics = JR.c('org::allbinary::canvas::GameStatisticsFactory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_NullDisplayable or org::allbinary::game::displayable::canvas::NullDisplayable.jclinit;
        return $jsf_NullDisplayable__SINGLETON;
    }
    method jinit_NullDisplayable_0() {
        self.jinit_Canvas_0();
        self.initFields_NullDisplayable();
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_baseGameStatistics.nextRefresh_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::NullDisplayable', org::allbinary::game::displayable::canvas::NullDisplayable);

