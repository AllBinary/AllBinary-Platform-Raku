# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicTouchButtonCellPositionFactory;

class org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory is java::lang::Object {

    submethod TWEAK() { $jci_BasicTouchButtonCellPositionFactory or org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicTouchButtonCellPositionFactory;
        $jci_BasicTouchButtonCellPositionFactory = True;
    }

    method initFields_BasicTouchButtonCellPositionFactory() {
        self;
    }
    method jinit_BasicTouchButtonCellPositionFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicTouchButtonCellPositionFactory();
        self;
    }
    method init_0() {
        $jci_BasicTouchButtonCellPositionFactory or org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory.jclinit;
    }
}


JR.register('org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory', org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory);

