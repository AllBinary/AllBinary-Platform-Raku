# Generated Code Do Not Modify
# package org.allbinary.logic.java.characters
use v6.d;
need JR;
need java::lang::Object;
my $jci_CharacterSetData;
my $jsf_CharacterSetData__instance = Any;

class org::allbinary::logic::java::characters::CharacterSetData is java::lang::Object {
    has $.jf_US_ASCII is rw = Any;
    has $.jf_ISO_8859_1 is rw = Any;
    has $.jf_UTF_8 is rw = Any;
    has $.jf_UTF_16 is rw = Any;
    has $.jf_UTF_16BE is rw = Any;
    has $.jf_UTF_16LE is rw = Any;

    submethod TWEAK() { $jci_CharacterSetData or org::allbinary::logic::java::characters::CharacterSetData.jclinit; }

    method jclinit() {
        return if $jci_CharacterSetData;
        $jci_CharacterSetData = True;
        $jsf_CharacterSetData__instance = JR.c('org::allbinary::logic::java::characters::CharacterSetData').new.jinit_CharacterSetData_0();
    }
    method jsget_instance() is rw { $jci_CharacterSetData or org::allbinary::logic::java::characters::CharacterSetData.jclinit; $jsf_CharacterSetData__instance }

    method initFields_CharacterSetData() {
        $!jf_US_ASCII = 'US-ASCII';
        $!jf_ISO_8859_1 = 'ISO-8859-1';
        $!jf_UTF_8 = 'UTF-8';
        $!jf_UTF_16 = 'UTF-16';
        $!jf_UTF_16BE = 'UTF-16BE';
        $!jf_UTF_16LE = 'UTF-16LE';
        self;
    }
    method getInstance_0() {
        $jci_CharacterSetData or org::allbinary::logic::java::characters::CharacterSetData.jclinit;
        return $jsf_CharacterSetData__instance;
    }
    method jinit_CharacterSetData_0() {
        self.jinit_Object_0();
        self.initFields_CharacterSetData();
        self;
    }
}


JR.register('org::allbinary::logic::java::characters::CharacterSetData', org::allbinary::logic::java::characters::CharacterSetData);

