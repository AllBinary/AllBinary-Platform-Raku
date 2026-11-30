# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::LocationPaintable;
my $jci_StringLocationPaintable;

class org::allbinary::graphics::paint::StringLocationPaintable is org::allbinary::graphics::paint::LocationPaintable {
    has $.jf_value is rw = Any;

    submethod TWEAK() { $jci_StringLocationPaintable or org::allbinary::graphics::paint::StringLocationPaintable.jclinit; }

    method jclinit() {
        return if $jci_StringLocationPaintable;
        $jci_StringLocationPaintable = True;
        org::allbinary::graphics::paint::LocationPaintable.jclinit;
    }

    method initFields_StringLocationPaintable() {
        self;
    }
    method jinit_StringLocationPaintable_1($value is copy) {
        self.jinit_LocationPaintable_0();
        self.initFields_StringLocationPaintable();
        $!jf_value = $value;
        self;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $graphics.drawString_4($!jf_value, $x, $y, 0);
    }
}


JR.register('org::allbinary::graphics::paint::StringLocationPaintable', org::allbinary::graphics::paint::StringLocationPaintable);

