# Generated Code Do Not Modify
# package org.allbinary.data
use v6.d;
need JR;
need java::lang::Object;
my $jci_CamelCaseUtil;
my $jsf_CamelCaseUtil__instance = Any;

class org::allbinary::data::CamelCaseUtil is java::lang::Object {
    has $.jf_commonSeps is rw = Any;

    submethod TWEAK() { $jci_CamelCaseUtil or org::allbinary::data::CamelCaseUtil.jclinit; }

    method jclinit() {
        return if $jci_CamelCaseUtil;
        $jci_CamelCaseUtil = True;
        $jsf_CamelCaseUtil__instance = JR.c('org::allbinary::data::CamelCaseUtil').new.jinit_CamelCaseUtil_0();
    }
    method jsget_instance() is rw { $jci_CamelCaseUtil or org::allbinary::data::CamelCaseUtil.jclinit; $jsf_CamelCaseUtil__instance }

    method initFields_CamelCaseUtil() {
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        self;
    }

    method jinit_CamelCaseUtil_0() {
        self.jinit_Object_0();
        self.initFields_CamelCaseUtil();
        self;
    }
    method getInstance_0() {
        $jci_CamelCaseUtil or org::allbinary::data::CamelCaseUtil.jclinit;
        return $jsf_CamelCaseUtil__instance;
    }
    method getAsCamelCase_2($string is copy, $stringBuilder is copy) {
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        $stringBuilder.delete_2(0, $stringBuilder.length_0());
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $tokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1($!jf_commonSeps.jf_UNDERSCORE);
        $tokenizer.getTokensFromString_2($string, $list);
        my $size = $list.size_0();
        my $word = Any;
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            $word = $list.get_1($i);
            $word = ($stringValidationUtil.isEmpty_1($word) ?? $word !! JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().appendchar_1(JR.c('java::lang::Character').toUpperCase_1($word.charAt_1(0))).append_1($word.substring_1(1).toLowerCase_0()).toString_0());
            $stringBuilder.append_1($word);
        }
        }
        return $stringBuilder.toString_0();
    }
}


JR.register('org::allbinary::data::CamelCaseUtil', org::allbinary::data::CamelCaseUtil);

