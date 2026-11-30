# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::paint::BasicGameDemoPaintable;
need org::allbinary::graphics::color::ColorChangeListener;
my $jci_GameScrollMenuPaintable;

class org::allbinary::game::paint::GameScrollMenuPaintable is org::allbinary::game::paint::BasicGameDemoPaintable does org::allbinary::graphics::color::ColorChangeListener {

    submethod TWEAK() { $jci_GameScrollMenuPaintable or org::allbinary::game::paint::GameScrollMenuPaintable.jclinit; }

    method jclinit() {
        return if $jci_GameScrollMenuPaintable;
        $jci_GameScrollMenuPaintable = True;
        org::allbinary::game::paint::BasicGameDemoPaintable.jclinit;
    }

    method initFields_GameScrollMenuPaintable() {
        self;
    }
    method jinit_GameScrollMenuPaintable_4($mainDemoStatePaintable is copy, $ownershipPaintable is copy, $helpPaintableInterface is copy, $basicColor is copy) {
        self.jinit_BasicGameDemoPaintable_3($mainDemoStatePaintable, $ownershipPaintable, $helpPaintableInterface);
        self.initFields_GameScrollMenuPaintable();
        self.setColor_1($basicColor);
        JR.c('org::allbinary::graphics::color::ColorChangeEventHandler').getInstance_0().addListenerInterface_1(self);
        self;
    }
    method setState_1($state is copy) {
        self.setCurrentStatePaintable_1(self.getMainDemoStatePaintable_0());
    }
    method onEvent_1($eventObject is copy) {
    }
    method setColor_1($basicColor is copy) {
        my $mainGameDemoStatePaintable = self.getMainDemoStatePaintable_0();
        my $formPaintable = $mainGameDemoStatePaintable.getMenuPaintableInterface_0();
        my $scrollSelectionForm = $formPaintable.getForm_0();
        $mainGameDemoStatePaintable.getOwnershipPaintableInterface_0().setBasicColorP_1($basicColor);
        $scrollSelectionForm.setButtonBasicColor_1($basicColor);
        my $item = Any;
        my $stringComponent = Any;
        {
            my $index = JR.i32($scrollSelectionForm.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $item = $scrollSelectionForm.get_1($index);
            $stringComponent = $item.getLabelStringComponent_0();
            if ((($stringComponent).defined)) {
                $stringComponent.setForegroundBasicColor_1($basicColor);
            }
        }
        }
    }
}


JR.register('org::allbinary::game::paint::GameScrollMenuPaintable', org::allbinary::game::paint::GameScrollMenuPaintable);

