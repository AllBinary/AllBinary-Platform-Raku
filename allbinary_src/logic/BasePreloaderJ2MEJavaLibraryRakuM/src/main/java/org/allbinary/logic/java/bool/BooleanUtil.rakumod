# Generated Code Do Not Modify
# package org.allbinary.logic.java.bool
use v6.d;
need JR;
need java::lang::Object;
my $jci_BooleanUtil;
my $jsf_BooleanUtil__instance = Any;

class org::allbinary::logic::java::bool::BooleanUtil is java::lang::Object {
    has $.jf_tsUtil is rw = Any;

    submethod TWEAK() { $jci_BooleanUtil or org::allbinary::logic::java::bool::BooleanUtil.jclinit; }

    method jclinit() {
        return if $jci_BooleanUtil;
        $jci_BooleanUtil = True;
        $jsf_BooleanUtil__instance = JR.c('org::allbinary::logic::java::bool::BooleanUtil').new.jinit_BooleanUtil_0();
    }
    method jsget_instance() is rw { $jci_BooleanUtil or org::allbinary::logic::java::bool::BooleanUtil.jclinit; $jsf_BooleanUtil__instance }

    method initFields_BooleanUtil() {
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_BooleanUtil or org::allbinary::logic::java::bool::BooleanUtil.jclinit;
        return $jsf_BooleanUtil__instance;
    }
    method jinit_BooleanUtil_0() {
        self.jinit_Object_0();
        self.initFields_BooleanUtil();
        self;
    }
    method getFromString_1($booleanString is copy) {
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        my $booleanFactory = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0();
        if ($stringValidationUtil.isEmpty_1($booleanString)) {
            return False;
        }
        my $booleanStringLowerCase = $booleanString.toLowerCase_0();
        if (($!jf_tsUtil.compareTo_2($booleanStringLowerCase, $booleanFactory.jf_TRUE_STRING) == 0)) {
            return True;
        } elsif (($!jf_tsUtil.compareTo_2($booleanStringLowerCase, $booleanFactory.jf_FALSE_STRING) == 0)) {
            return False;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Invalid booleanString - Must be true or false'));
        }
    }
    method isStringBoolean_1($booleanString is copy) {
        my $booleanFactory = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0();
        my $booleanStringLowerCase = $booleanString.toLowerCase_0();
        if ((($booleanStringLowerCase.compareTo_1($booleanFactory.jf_TRUE_STRING) == 0) || ($booleanStringLowerCase.compareTo_1($booleanFactory.jf_FALSE_STRING) == 0))) {
            return True;
        }
        return False;
    }
    method toStringFromBooleanArray_1($booleanArray is copy) {
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $size = $booleanArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $stringMaker.appendboolean_1($booleanArray[$index]);
        }
        }
        return $stringMaker.toString_0();
    }
}


JR.register('org::allbinary::logic::java::bool::BooleanUtil', org::allbinary::logic::java::bool::BooleanUtil);

