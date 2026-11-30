# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_MainGameDemoStatePaintable;

class org::allbinary::game::paint::MainGameDemoStatePaintable is org::allbinary::graphics::paint::Paintable {
    has $.jf_ownershipPaintableInterface is rw = Any;
    has $.jf_menuPaintableInterface is rw = Any;

    submethod TWEAK() { $jci_MainGameDemoStatePaintable or org::allbinary::game::paint::MainGameDemoStatePaintable.jclinit; }

    method jclinit() {
        return if $jci_MainGameDemoStatePaintable;
        $jci_MainGameDemoStatePaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_MainGameDemoStatePaintable() {
        self;
    }
    method jinit_MainGameDemoStatePaintable_2($ownershipPaintableInterface is copy, $menuPaintableInterface is copy) {
        self.jinit_Paintable_0();
        self.initFields_MainGameDemoStatePaintable();
        $!jf_ownershipPaintableInterface = $ownershipPaintableInterface;
        $!jf_menuPaintableInterface = $menuPaintableInterface;
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_menuPaintableInterface.paint_1($graphics);
        $!jf_ownershipPaintableInterface.paint_1($graphics);
    }
    method getOwnershipPaintableInterface_0() {
        return $!jf_ownershipPaintableInterface;
    }
    method getMenuPaintableInterface_0() {
        return $!jf_menuPaintableInterface;
    }
}


JR.register('org::allbinary::game::paint::MainGameDemoStatePaintable', org::allbinary::game::paint::MainGameDemoStatePaintable);

