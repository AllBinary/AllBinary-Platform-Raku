# Generated Code Do Not Modify
# package org.allbinary.logic.java.character
use v6.d;
need JR;
need java::lang::Object;
my $jci_CharArrayFactory;
my $jsf_CharArrayFactory__instance = Any;

class org::allbinary::logic::java::character::CharArrayFactory is java::lang::Object {
    has $.jf_zeroCharArray is rw = Any;

    submethod TWEAK() { $jci_CharArrayFactory or org::allbinary::logic::java::character::CharArrayFactory.jclinit; }

    method jclinit() {
        return if $jci_CharArrayFactory;
        $jci_CharArrayFactory = True;
        $jsf_CharArrayFactory__instance = JR.c('org::allbinary::logic::java::character::CharArrayFactory').new.jinit_CharArrayFactory_0();
    }
    method jsget_instance() is rw { $jci_CharArrayFactory or org::allbinary::logic::java::character::CharArrayFactory.jclinit; $jsf_CharArrayFactory__instance }

    method initFields_CharArrayFactory() {
        $!jf_zeroCharArray = JR.newArray(0, 0);
        self;
    }

    method jinit_CharArrayFactory_0() {
        self.jinit_Object_0();
        self.initFields_CharArrayFactory();
        self;
    }
    method getInstance_0() {
        $jci_CharArrayFactory or org::allbinary::logic::java::character::CharArrayFactory.jclinit;
        return $jsf_CharArrayFactory__instance;
    }
    method getZeroCharArray_0() {
        return $!jf_zeroCharArray;
    }
}


JR.register('org::allbinary::logic::java::character::CharArrayFactory', org::allbinary::logic::java::character::CharArrayFactory);

