# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShapeType;

class org::allbinary::animation::ShapeType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_ShapeType or org::allbinary::animation::ShapeType.jclinit; }

    method jclinit() {
        return if $jci_ShapeType;
        $jci_ShapeType = True;
    }

    method initFields_ShapeType() {
        self;
    }
    method jinit_ShapeType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_ShapeType();
        $!jf_name = $name;
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::animation::ShapeType', org::allbinary::animation::ShapeType);

