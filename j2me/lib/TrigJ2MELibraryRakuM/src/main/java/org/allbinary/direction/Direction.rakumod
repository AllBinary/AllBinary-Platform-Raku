# Generated Code Do Not Modify
# package org.allbinary.direction
use v6.d;
need JR;
need java::lang::Object;
my $jci_Direction;
my $jsf_Direction__directionArray = Any;

class org::allbinary::direction::Direction is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_otherName is rw = Any;
    has $.jf_value is rw = 0;
    has $.jf_frameFactor is rw = 0;

    submethod TWEAK() { $jci_Direction or org::allbinary::direction::Direction.jclinit; }

    method jclinit() {
        return if $jci_Direction;
        $jci_Direction = True;
        $jsf_Direction__directionArray = JR.newArray(13, Any);
    }
    method jsget_directionArray() is rw { $jci_Direction or org::allbinary::direction::Direction.jclinit; $jsf_Direction__directionArray }

    method initFields_Direction() {
        self;
    }
    method jinit_Direction_4($name is copy, $otherName is copy, $value is copy, $frameFactor is copy) {
        self.jinit_Object_0();
        self.initFields_Direction();
        $!jf_name = $name;
        $!jf_otherName = $otherName;
        $!jf_value = $value;
        $!jf_frameFactor = $frameFactor;
        $jsf_Direction__directionArray[$value] = self;
        self;
    }
    method getInstance_1($direction is copy) {
        $jci_Direction or org::allbinary::direction::Direction.jclinit;
        return $jsf_Direction__directionArray[$direction];
    }
    method getValue_0() {
        return $!jf_value;
    }
    method getFrameFactor_0() {
        return $!jf_frameFactor;
    }
    method getOtherName_0() {
        return $!jf_otherName;
    }
    method getName_0() {
        return $!jf_name;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Direction: ');
        $stringBuffer.append_1(self.getName_0());
        $stringBuffer.append_1(' Or: ');
        $stringBuffer.append_1(self.getOtherName_0());
        $stringBuffer.append_1(' Value: ');
        $stringBuffer.appendint_1($!jf_value);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::direction::Direction', org::allbinary::direction::Direction);

