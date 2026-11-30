# Generated Code Do Not Modify
# package org.allbinary.logic.string.tokens
use v6.d;
need JR;
need java::lang::Object;
my $jci_UniqueTokens;

class org::allbinary::logic::string::tokens::UniqueTokens is java::lang::Object {
    has $.jf_specialCharacters is rw = Any;

    submethod TWEAK() { $jci_UniqueTokens or org::allbinary::logic::string::tokens::UniqueTokens.jclinit; }

    method jclinit() {
        return if $jci_UniqueTokens;
        $jci_UniqueTokens = True;
    }

    method initFields_UniqueTokens() {
        $!jf_specialCharacters = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_UniqueTokens_0() {
        self.jinit_Object_0();
        self.initFields_UniqueTokens();
        $!jf_specialCharacters.add_1('!');
        $!jf_specialCharacters.add_1('@');
        $!jf_specialCharacters.add_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_POUND);
        $!jf_specialCharacters.add_1('$');
        $!jf_specialCharacters.add_1('%');
        $!jf_specialCharacters.add_1('^');
        $!jf_specialCharacters.add_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_AMPERSAND);
        $!jf_specialCharacters.add_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_STAR);
        $!jf_specialCharacters.add_1('(');
        $!jf_specialCharacters.add_1(')');
        $!jf_specialCharacters.add_1('-');
        $!jf_specialCharacters.add_1('_');
        $!jf_specialCharacters.add_1('+');
        $!jf_specialCharacters.add_1('=');
        $!jf_specialCharacters.add_1("\\");
        $!jf_specialCharacters.add_1('|');
        $!jf_specialCharacters.add_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
        $!jf_specialCharacters.add_1(',');
        $!jf_specialCharacters.add_1('<');
        $!jf_specialCharacters.add_1('>');
        $!jf_specialCharacters.add_1('?');
        $!jf_specialCharacters.add_1('/');
        $!jf_specialCharacters.add_1('~');
        $!jf_specialCharacters.add_1('`');
        self;
    }
    method getWhithoutDashesAndSkipNumberOnlyTokens_1($stringVector is copy) {
        {
            my $hashSet = JR.c('java::util::HashSet').new.jinit_HashSet_0();
            my $index = 0;
            my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
            while (($index < $stringVector.size_0())) {
                my $keywords = $stringVector.get_1($index);
                my $tokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1($commonSeps.jf_COMMA);
                my $keywordVector = $tokenizer.getTokensFromString_2($keywords, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
                {
                    my $forIndex = 0;
                    loop (; ($forIndex < $keywordVector.size_0()); JR.inc('INT', $forIndex, 1)) {
                    my $cleanString = $keywordVector.get_1($forIndex);
                    $cleanString = $cleanString.trim_0();
                    if (($cleanString.indexOf_1(45) != JR.i32(-1))) {
                        $cleanString = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2('-', $commonSeps.jf_SPACE).all_1($cleanString);
                    }
                    $hashSet.add_1($cleanString);
                    if (($cleanString.indexOf_1(32) != JR.i32(-1))) {
                        my $spaceTokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1($commonSeps.jf_SPACE);
                        my $subKeywordVector = $spaceTokenizer.getTokensFromString_2($cleanString, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
                        {
                            my $spaceIndex = 0;
                            loop (; ($spaceIndex < $subKeywordVector.size_0()); JR.inc('INT', $spaceIndex, 1)) {
                            my $subCleanString = $subKeywordVector.get_1($spaceIndex);
                            if (((!self.isSpecialCharacter_1($subCleanString)) && (!self.numberOnly_1($subCleanString)))) {
                                $hashSet.add_1($subCleanString);
                            }
                        }
                        }
                    }
                }
                }
                JR.inc('INT', $index, 1);
            }
            return $hashSet;
            CATCH { default {
                my $jcaughtN68500 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68500, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68500;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN68500);
                }
            } }
        }
    }
    method numberOnly_1($subCleaningString is copy) {
        {
            JR.c('java::lang::Integer').parseInt_1($subCleaningString);
            return True;
            CATCH { default {
                my $jcaughtN69722 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69722, JR.c('java::lang::NumberFormatException'))) {
                    my $e = $jcaughtN69722;
            return False;
                } else {
                    JR.throw($jcaughtN69722);
                }
            } }
        }
    }
    method isSpecialCharacter_1($subCleaningString is copy) {
        {
            my $index = 0;
            loop (; ($index < $!jf_specialCharacters.size_0()); JR.inc('INT', $index, 1)) {
            if (($subCleaningString.compareTo_1($!jf_specialCharacters.get_1($index)) == 0)) {
                return True;
            }
        }
        }
        return False;
    }
}


JR.register('org::allbinary::logic::string::tokens::UniqueTokens', org::allbinary::logic::string::tokens::UniqueTokens);

