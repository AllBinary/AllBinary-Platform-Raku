# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::BasicMenuInputProcessor;
my $jci_NoMenuInputProcessor;
my $jsf_NoMenuInputProcessor__SINGLETON = Any;

class org::allbinary::game::displayable::canvas::NoMenuInputProcessor is org::allbinary::game::displayable::canvas::BasicMenuInputProcessor {

    submethod TWEAK() { $jci_NoMenuInputProcessor or org::allbinary::game::displayable::canvas::NoMenuInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_NoMenuInputProcessor;
        $jci_NoMenuInputProcessor = True;
        org::allbinary::game::displayable::canvas::BasicMenuInputProcessor.jclinit;
        $jsf_NoMenuInputProcessor__SINGLETON = JR.c('org::allbinary::game::displayable::canvas::NoMenuInputProcessor').new.jinit_NoMenuInputProcessor_0();
    }
    method jsget_SINGLETON() is rw { $jci_NoMenuInputProcessor or org::allbinary::game::displayable::canvas::NoMenuInputProcessor.jclinit; $jsf_NoMenuInputProcessor__SINGLETON }

    method initFields_NoMenuInputProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_NoMenuInputProcessor or org::allbinary::game::displayable::canvas::NoMenuInputProcessor.jclinit;
        return $jsf_NoMenuInputProcessor__SINGLETON;
    }
    method jinit_NoMenuInputProcessor_0() {
        self.jinit_BasicMenuInputProcessor_3(JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0(), JR.i32(-1), JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS);
        self.initFields_NoMenuInputProcessor();
        self;
    }
    method onDownGameKeyEvent_1($gameKeyEvent is copy) {
    }
    method onUpGameKeyEvent_1($gameKeyEvent is copy) {
    }
    method onMotionGestureEvent_1($motionGestureEvent is copy) {
    }
}


JR.register('org::allbinary::game::displayable::canvas::NoMenuInputProcessor', org::allbinary::game::displayable::canvas::NoMenuInputProcessor);

