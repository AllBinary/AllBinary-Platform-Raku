# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector
use v6.d;
need JR;
need java::lang::Object;
my $jci_Vertex;

class org::allbinary::logic::math::vector::Vertex is java::lang::Object {
    has $.jf_x is rw = Any;
    has $.jf_y is rw = Any;
    has $.jf_z is rw = Any;

    submethod TWEAK() { $jci_Vertex or org::allbinary::logic::math::vector::Vertex.jclinit; }

    method jclinit() {
        return if $jci_Vertex;
        $jci_Vertex = True;
    }

    method initFields_Vertex() {
        $!jf_x = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(0);
        $!jf_y = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(0);
        $!jf_z = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(0);
        self;
    }
    method jinit_Vertex_0() {
        self.jinit_Object_0();
        self.initFields_Vertex();
        self;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $positionStrings = JR.c('org::allbinary::math::PositionStrings').getInstance_0();
        $stringBuffer.append_1($positionStrings.jf_X_LABEL);
        $stringBuffer.append_1($!jf_x.toString_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_Y_LABEL);
        $stringBuffer.append_1($!jf_y.toString_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_Z_LABEL);
        $stringBuffer.append_1($!jf_z.toString_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::math::vector::Vertex', org::allbinary::logic::math::vector::Vertex);

