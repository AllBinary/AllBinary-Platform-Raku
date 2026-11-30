# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::StatePaintable;
my $jci_BasicGameDemoPaintable;

class org::allbinary::game::paint::BasicGameDemoPaintable is org::allbinary::graphics::paint::StatePaintable {
    has $.jf_mainDemoStatePaintable is rw = Any;
    has $.jf_ownershipPaintable is rw = Any;
    has $.jf_helpPaintableInterface is rw = Any;
    has $.jf_currentStatePaintable is rw = Any;

    submethod TWEAK() { $jci_BasicGameDemoPaintable or org::allbinary::game::paint::BasicGameDemoPaintable.jclinit; }

    method jclinit() {
        return if $jci_BasicGameDemoPaintable;
        $jci_BasicGameDemoPaintable = True;
        org::allbinary::graphics::paint::StatePaintable.jclinit;
    }

    method initFields_BasicGameDemoPaintable() {
        $!jf_currentStatePaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        self;
    }
    method jinit_BasicGameDemoPaintable_3($mainDemoStatePaintable is copy, $ownershipPaintable is copy, $helpPaintableInterface is copy) {
        self.jinit_StatePaintable_0();
        self.initFields_BasicGameDemoPaintable();
        $!jf_mainDemoStatePaintable = $mainDemoStatePaintable;
        self.setCurrentStatePaintable_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
        $!jf_ownershipPaintable = $ownershipPaintable;
        $!jf_helpPaintableInterface = $helpPaintableInterface;
        self;
    }
    method setState_1($state is copy) {
        if (($state == 0)) {
            self.setCurrentStatePaintable_1(self.getMainDemoStatePaintable_0());
        } elsif (($state == 1)) {
            self.setCurrentStatePaintable_1($!jf_helpPaintableInterface);
        } else {
            self.setCurrentStatePaintable_1($!jf_ownershipPaintable);
        }
    }
    method paint_1($graphics is copy) {
        self.getCurrentStatePaintable_0().paint_1($graphics);
    }
    method getHelpPaintableInterface_0() {
        return $!jf_helpPaintableInterface;
    }
    method setCurrentStatePaintable_1($currentStatePaintable is copy) {
        $!jf_currentStatePaintable = $currentStatePaintable;
    }
    method getCurrentStatePaintable_0() {
        return $!jf_currentStatePaintable;
    }
    method getMainDemoStatePaintable_0() {
        return $!jf_mainDemoStatePaintable;
    }
}


JR.register('org::allbinary::game::paint::BasicGameDemoPaintable', org::allbinary::game::paint::BasicGameDemoPaintable);

