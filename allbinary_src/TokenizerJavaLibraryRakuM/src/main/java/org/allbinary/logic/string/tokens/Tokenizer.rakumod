# Generated Code Do Not Modify
# package org.allbinary.logic.string.tokens
use v6.d;
need JR;
need java::lang::Object;
my $jci_Tokenizer;

class org::allbinary::logic::string::tokens::Tokenizer is java::lang::Object {
    has $.jf_sep is rw = Any;
    has $.jf_endSep is rw = Any;

    submethod TWEAK() { $jci_Tokenizer or org::allbinary::logic::string::tokens::Tokenizer.jclinit; }

    method jclinit() {
        return if $jci_Tokenizer;
        $jci_Tokenizer = True;
    }

    method initFields_Tokenizer() {
        $!jf_endSep = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_Tokenizer_1($sep is copy) {
        self.jinit_Object_0();
        self.initFields_Tokenizer();
        if ((JR.c('org::allbinary::TsUtil').getInstance_0().compareTo_2($sep, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING) == 0)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Sep provided is not valid'));
        }
        $!jf_sep = $sep;
        self;
    }
    method setSep_1($sep is copy) {
        $!jf_sep = $sep;
    }
    method setEndSep_1($endSep is copy) {
        $!jf_endSep = $endSep;
    }
    method getInsideSep_1($string is copy) {
        my $tokenList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $index = 0;
        my $size = $string.length_0();
        while (($index < $size)) {
            $index = $string.indexOf_2($!jf_sep, $index);
            if (($index != JR.i32(-1))) {
                my $end = $string.indexOf_2($!jf_endSep, JR.i32($index + $!jf_sep.length_0()));
                if (($end != JR.i32(-1))) {
                    $tokenList.add_1($string.substring_2(JR.i32($index + $!jf_sep.length_0()), JR.i32($end - (JR.i32($!jf_endSep.length_0() - 1)))));
                    $index = JR.i32($end + $!jf_endSep.length_0());
                } else {
                }
            } else {
                last;
            }
        }
        return $tokenList;
    }
    method getTokensFromString_2($string is copy, $tokenVector is copy) {
        my $index = 0;
        my $end = 0;
        while (($index < $string.length_0())) {
            $end = $string.indexOf_2($!jf_sep, $index);
            if (($end != JR.i32(-1))) {
                $tokenVector.add_1($string.substring_2($index, $end));
                $index = JR.i32($end + $!jf_sep.length_0());
            } else {
                $tokenVector.add_1($string.substring_2($index, $string.length_0()));
                last;
            }
        }
        return $tokenVector;
    }
    method getTokens_1($stringVector is copy) {
        my $tokenHashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        my $string = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        my $end = 0;
        my $size = $stringVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $string = $stringVector.jf_objectArray[$index];
            $end = $string.indexOf_1($!jf_sep);
            if (($end >= 0)) {
                $tokenHashtable.put_2($string.substring_2(0, $end), $string.substring_2(JR.i32($end + 1), $string.length_0()));
            }
        }
        }
        return $tokenHashtable;
    }
}


JR.register('org::allbinary::logic::string::tokens::Tokenizer', org::allbinary::logic::string::tokens::Tokenizer);

