# Generated Code Do Not Modify
# package org.allbinary.logic.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_StringValidationJSEUtil;

class org::allbinary::logic::string::StringValidationJSEUtil is java::lang::Object {

    submethod TWEAK() { $jci_StringValidationJSEUtil or org::allbinary::logic::string::StringValidationJSEUtil.jclinit; }

    method jclinit() {
        return if $jci_StringValidationJSEUtil;
        $jci_StringValidationJSEUtil = True;
    }

    method initFields_StringValidationJSEUtil() {
        self;
    }
    method jinit_StringValidationJSEUtil_0() {
        self.jinit_Object_0();
        self.initFields_StringValidationJSEUtil();
        self;
    }
    method isBlank_1($string is copy) {
        $jci_StringValidationJSEUtil or org::allbinary::logic::string::StringValidationJSEUtil.jclinit;
        my $len = $string.length_0();
        {
            my $i = 0;
            loop (; ($i < $len); JR.inc('INT', $i, 1)) {
            my $c = $string.charAt_1($i);
            if ((JR.same(JR.c('java::lang::Character').isWhitespace_1($c), False))) {
                return False;
            }
        }
        }
        return True;
    }
}


JR.register('org::allbinary::logic::string::StringValidationJSEUtil', org::allbinary::logic::string::StringValidationJSEUtil);

