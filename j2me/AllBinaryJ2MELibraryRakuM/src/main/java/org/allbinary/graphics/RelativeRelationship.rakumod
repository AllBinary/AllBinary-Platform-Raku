# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_RelativeRelationship;
my $jsf_RelativeRelationship__NULL_RELATIVE_RELATIONSHIP = Any;

class org::allbinary::graphics::RelativeRelationship is java::lang::Object {
    has $.jf_typesAllowedList is rw = Any;
    has $.jf_x is rw = 0;
    has $.jf_y is rw = 0;
    has $.jf_z is rw = 0;

    submethod TWEAK() { $jci_RelativeRelationship or org::allbinary::graphics::RelativeRelationship.jclinit; }

    method jclinit() {
        return if $jci_RelativeRelationship;
        $jci_RelativeRelationship = True;
        $jsf_RelativeRelationship__NULL_RELATIVE_RELATIONSHIP = JR.c('org::allbinary::graphics::RelativeRelationship').new.jinit_RelativeRelationship_2(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0());
    }
    method jsget_NULL_RELATIVE_RELATIONSHIP() is rw { $jci_RelativeRelationship or org::allbinary::graphics::RelativeRelationship.jclinit; $jsf_RelativeRelationship__NULL_RELATIVE_RELATIONSHIP }

    method initFields_RelativeRelationship() {
        self;
    }
    method jinit_RelativeRelationship_2($point is copy, $typesAllowedList is copy) {
        self.jinit_Object_0();
        self.initFields_RelativeRelationship();
        $!jf_x = $point.getX_0();
        $!jf_y = $point.getY_0();
        $!jf_z = $point.getZ_0();
        $!jf_typesAllowedList = $typesAllowedList;
        self;
    }
    method getX_0() {
        return $!jf_x;
    }
    method getY_0() {
        return $!jf_y;
    }
    method getZ_0() {
        return $!jf_z;
    }
    method getTypesAllowedList_0() {
        return $!jf_typesAllowedList;
    }
    method setTypesAllowedList_1($typesAllowedList is copy) {
        $!jf_typesAllowedList = $typesAllowedList;
    }
}


JR.register('org::allbinary::graphics::RelativeRelationship', org::allbinary::graphics::RelativeRelationship);

