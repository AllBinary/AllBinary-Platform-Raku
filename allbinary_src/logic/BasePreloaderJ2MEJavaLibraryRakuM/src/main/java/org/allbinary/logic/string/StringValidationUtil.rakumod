# Generated Code Do Not Modify
# package org.allbinary.logic.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_StringValidationUtil;
my $jsf_StringValidationUtil__instance = Any;

class org::allbinary::logic::string::StringValidationUtil is java::lang::Object {
    has $.jf_stringUtil is rw = Any;
    has $.jf_tsUtil is rw = Any;

    submethod TWEAK() { $jci_StringValidationUtil or org::allbinary::logic::string::StringValidationUtil.jclinit; }

    method jclinit() {
        return if $jci_StringValidationUtil;
        $jci_StringValidationUtil = True;
        $jsf_StringValidationUtil__instance = JR.c('org::allbinary::logic::string::StringValidationUtil').new.jinit_StringValidationUtil_0();
    }
    method jsget_instance() is rw { $jci_StringValidationUtil or org::allbinary::logic::string::StringValidationUtil.jclinit; $jsf_StringValidationUtil__instance }

    method initFields_StringValidationUtil() {
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_StringValidationUtil or org::allbinary::logic::string::StringValidationUtil.jclinit;
        return $jsf_StringValidationUtil__instance;
    }
    method jinit_StringValidationUtil_0() {
        self.jinit_Object_0();
        self.initFields_StringValidationUtil();
        self;
    }
    method containsSpaces_1($value is copy) {
        if (($value.indexOf_1(32) >= 0)) {
            return True;
        }
        return False;
    }
    method isNumber_1($value is copy) {
        my $numberOfDecimalPoints = 0;
        {
            my $index = 0;
            loop (; ($index < $value.length_0()); JR.inc('INT', $index, 1)) {
            my $digit = $value.charAt_1($index);
            if (((!self.isNumberFromChar_1($digit)) && ($digit != 46))) {
                return False;
            }
            if (($digit == 46)) {
                JR.inc('INT', $numberOfDecimalPoints, 1);
                if (($numberOfDecimalPoints > 1)) {
                    return False;
                }
            }
        }
        }
        return True;
    }
    method isNumberFromChar_1($digit is copy) {
        if ((((((((((($digit != 48) && ($digit != 49)) && ($digit != 50)) && ($digit != 51)) && ($digit != 52)) && ($digit != 53)) && ($digit != 54)) && ($digit != 55)) && ($digit != 56)) && ($digit != 57))) {
            return False;
        }
        return True;
    }
    method isValidRequired_3($value is copy, $min is copy, $max is copy) {
        if ((($value.length_0() < $min) || ($value.length_0() > $max))) {
            return False;
        }
        return True;
    }
    method isValidRequiredNumber_3($value is copy, $min is copy, $max is copy) {
        if (((self.isEmpty_1($value) || ($value.length_0() < $min)) || ($value.length_0() > $max))) {
            return False;
        }
        if ((!self.isNumber_1($value))) {
            return False;
        }
        return True;
    }
    method isValidNotRequired_3($value is copy, $min is copy, $max is copy) {
        if (($value.length_0() > 0)) {
            if ((($value.length_0() < $min) || ($value.length_0() > $max))) {
                return False;
            }
        }
        return True;
    }
    method isValidNotRequiredNumber_3($value is copy, $min is copy, $max is copy) {
        if (($value.length_0() > 0)) {
            if (((($!jf_tsUtil.compareTo_2($value, $!jf_stringUtil.jf_NULL_STRING) == 0) || ($value.length_0() < $min)) || ($value.length_0() > $max))) {
                return False;
            }
            if ((!self.isNumber_1($value))) {
                return False;
            }
        }
        return True;
    }
    method isEmpty_1($string is copy) {
        if ((($!jf_tsUtil.compareTo_2($string, $!jf_stringUtil.jf_NULL_STRING) != 0) && ($!jf_tsUtil.compareTo_2($string, $!jf_stringUtil.jf_EMPTY_STRING) != 0))) {
            return False;
        } else {
            return True;
        }
    }
}


JR.register('org::allbinary::logic::string::StringValidationUtil', org::allbinary::logic::string::StringValidationUtil);

