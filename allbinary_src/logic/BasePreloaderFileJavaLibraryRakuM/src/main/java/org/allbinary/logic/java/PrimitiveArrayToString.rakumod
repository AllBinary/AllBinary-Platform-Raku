# Generated Code Do Not Modify
# package org.allbinary.logic.java
use v6.d;
need JR;
need java::lang::Object;
my $jci_PrimitiveArrayToString;

class org::allbinary::logic::java::PrimitiveArrayToString is java::lang::Object {

    submethod TWEAK() { $jci_PrimitiveArrayToString or org::allbinary::logic::java::PrimitiveArrayToString.jclinit; }

    method jclinit() {
        return if $jci_PrimitiveArrayToString;
        $jci_PrimitiveArrayToString = True;
    }

    method initFields_PrimitiveArrayToString() {
        self;
    }

    method jinit_PrimitiveArrayToString_0() {
        self.jinit_Object_0();
        self.initFields_PrimitiveArrayToString();
        self;
    }
    method toString_1($floats is copy) {
        $jci_PrimitiveArrayToString or org::allbinary::logic::java::PrimitiveArrayToString.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $index = 0;
            loop (; ($index < $floats.elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.appendfloat_1($floats[$index]);
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::java::PrimitiveArrayToString', org::allbinary::logic::java::PrimitiveArrayToString);

