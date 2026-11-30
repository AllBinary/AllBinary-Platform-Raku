# Generated Code Do Not Modify
# package org.allbinary.logic.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_SpecialCharacterUtil;

class org::allbinary::logic::string::SpecialCharacterUtil is java::lang::Object {

    submethod TWEAK() { $jci_SpecialCharacterUtil or org::allbinary::logic::string::SpecialCharacterUtil.jclinit; }

    method jclinit() {
        return if $jci_SpecialCharacterUtil;
        $jci_SpecialCharacterUtil = True;
    }

    method initFields_SpecialCharacterUtil() {
        self;
    }

    method jinit_SpecialCharacterUtil_0() {
        self.jinit_Object_0();
        self.initFields_SpecialCharacterUtil();
        self;
    }
    method getHashMap_0() {
        $jci_SpecialCharacterUtil or org::allbinary::logic::string::SpecialCharacterUtil.jclinit;
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2('!', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2('@', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2($commonPhoneStrings.jf_POUND, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2('$', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2('%', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2('^', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2($commonSeps.jf_AMPERSAND, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2($commonPhoneStrings.jf_STAR, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2($commonSeps.jf_PARENTHESIS_OPEN, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2($commonSeps.jf_PARENTHESIS_CLOSE, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2($commonSeps.jf_DASH, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2($commonSeps.jf_UNDERSCORE, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2(JR.c('org::allbinary::logic::math::MathData').getInstance_0().jf_PLUS, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2($commonSeps.jf_EQUALS, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2("\\", $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2('|', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2(',', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2('<', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2('>', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2('?', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR, $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2('~', $stringUtil.jf_EMPTY_STRING);
        $hashMap.put_2('`', $stringUtil.jf_EMPTY_STRING);
        return $hashMap;
    }
}


JR.register('org::allbinary::logic::string::SpecialCharacterUtil', org::allbinary::logic::string::SpecialCharacterUtil);

