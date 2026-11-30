# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt
use v6.d;
need JR;
need java::lang::Object;
my $jci_DatabaseEncoder;

class org::allbinary::logic::system::security::crypt::DatabaseEncoder is java::lang::Object {

    submethod TWEAK() { $jci_DatabaseEncoder or org::allbinary::logic::system::security::crypt::DatabaseEncoder.jclinit; }

    method jclinit() {
        return if $jci_DatabaseEncoder;
        $jci_DatabaseEncoder = True;
    }

    method initFields_DatabaseEncoder() {
        self;
    }
    method jinit_DatabaseEncoder_0() {
        self.jinit_Object_0();
        self.initFields_DatabaseEncoder();
        self;
    }
    method encode_1($value is copy) {
        $jci_DatabaseEncoder or org::allbinary::logic::system::security::crypt::DatabaseEncoder.jclinit;
        {
            my $array = $value;
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            {
                my $index = 0;
                loop (; ($index < $array.elems); JR.inc('INT', $index, 1)) {
                $stringBuffer.append_1($array[$index].toString_0());
                if (($index < JR.i32($array.elems - 1))) {
                    $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
                }
            }
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN67852 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67852, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67852;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, 'DatabaseEncoder', 'decode', $e);
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
                } else {
                    JR.throw($jcaughtN67852);
                }
            } }
        }
    }
    method decode_1($value is copy) {
        $jci_DatabaseEncoder or org::allbinary::logic::system::security::crypt::DatabaseEncoder.jclinit;
        {
            my $tokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
            my $vector = $tokenizer.getTokensFromString_2($value, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
            my $size = $vector.size_0();
            my $decode = JR.newArray($size, 0);
            my $byteOfData = Any;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $byteOfData = $vector.jf_objectArray[$index];
                $decode[$index] = JR.c('java::lang::Byte').parseByte_1($byteOfData);
            }
            }
            return $decode;
            CATCH { default {
                my $jcaughtN68436 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68436, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68436;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putSE_4($commonStrings.jf_EXCEPTION, 'DatabaseEncoder', 'decode', $e);
            return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY;
                } else {
                    JR.throw($jcaughtN68436);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::crypt::DatabaseEncoder', org::allbinary::logic::system::security::crypt::DatabaseEncoder);

