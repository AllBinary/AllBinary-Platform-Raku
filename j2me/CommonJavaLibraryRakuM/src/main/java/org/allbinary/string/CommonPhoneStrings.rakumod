# Generated Code Do Not Modify
# package org.allbinary.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_CommonPhoneStrings;
my $jsf_CommonPhoneStrings__instance = Any;

class org::allbinary::string::CommonPhoneStrings is java::lang::Object {
    has $.jf_UP is rw = Any;
    has $.jf_DOWN is rw = Any;
    has $.jf_LEFT is rw = Any;
    has $.jf_RIGHT is rw = Any;
    has $.jf_ZERO is rw = Any;
    has $.jf_ONE is rw = Any;
    has $.jf_TWO is rw = Any;
    has $.jf_THREE is rw = Any;
    has $.jf_FOUR is rw = Any;
    has $.jf_FIVE is rw = Any;
    has $.jf_SIX is rw = Any;
    has $.jf_SEVEN is rw = Any;
    has $.jf_EIGHT is rw = Any;
    has $.jf_NINE is rw = Any;
    has $.jf_POUND is rw = Any;
    has $.jf_STAR is rw = Any;
    has $.jf_FIRE is rw = Any;

    submethod TWEAK() { $jci_CommonPhoneStrings or org::allbinary::string::CommonPhoneStrings.jclinit; }

    method jclinit() {
        return if $jci_CommonPhoneStrings;
        $jci_CommonPhoneStrings = True;
        $jsf_CommonPhoneStrings__instance = JR.c('org::allbinary::string::CommonPhoneStrings').new.jinit_CommonPhoneStrings_0();
    }
    method jsget_instance() is rw { $jci_CommonPhoneStrings or org::allbinary::string::CommonPhoneStrings.jclinit; $jsf_CommonPhoneStrings__instance }

    method initFields_CommonPhoneStrings() {
        $!jf_UP = 'UP';
        $!jf_DOWN = 'DOWN';
        $!jf_LEFT = 'LEFT';
        $!jf_RIGHT = 'RIGHT';
        $!jf_ZERO = '0';
        $!jf_ONE = '1';
        $!jf_TWO = '2';
        $!jf_THREE = '3';
        $!jf_FOUR = '4';
        $!jf_FIVE = '5';
        $!jf_SIX = '6';
        $!jf_SEVEN = '7';
        $!jf_EIGHT = '8';
        $!jf_NINE = '9';
        $!jf_POUND = '#';
        $!jf_STAR = '*';
        $!jf_FIRE = 'FIRE';
        self;
    }

    method jinit_CommonPhoneStrings_0() {
        self.jinit_Object_0();
        self.initFields_CommonPhoneStrings();
        self;
    }
    method getInstance_0() {
        $jci_CommonPhoneStrings or org::allbinary::string::CommonPhoneStrings.jclinit;
        return $jsf_CommonPhoneStrings__instance;
    }
}


JR.register('org::allbinary::string::CommonPhoneStrings', org::allbinary::string::CommonPhoneStrings);

