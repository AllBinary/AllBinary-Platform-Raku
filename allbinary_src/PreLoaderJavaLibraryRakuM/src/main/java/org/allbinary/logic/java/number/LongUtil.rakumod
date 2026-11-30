# Generated Code Do Not Modify
# package org.allbinary.logic.java.number
use v6.d;
need JR;
need java::lang::Object;
my $jci_LongUtil;

class org::allbinary::logic::java::number::LongUtil is java::lang::Object {

    submethod TWEAK() { $jci_LongUtil or org::allbinary::logic::java::number::LongUtil.jclinit; }

    method jclinit() {
        return if $jci_LongUtil;
        $jci_LongUtil = True;
    }

    method initFields_LongUtil() {
        self;
    }
    method jinit_LongUtil_0() {
        self.jinit_Object_0();
        self.initFields_LongUtil();
        self;
    }
    method fillIn_1($end is copy) {
        $jci_LongUtil or org::allbinary::logic::java::number::LongUtil.jclinit;
        my $frameStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if (($frameStringBuffer.length_0() < JR.c('org::allbinary::logic::java::number::LongData').jsget_MAX_LONG_LENGTH)) {
            my $commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
            my $size = JR.i32(JR.c('org::allbinary::logic::java::number::LongData').jsget_MAX_LONG_LENGTH - $frameStringBuffer.length_0());
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $frameStringBuffer.append_1($commonPhoneStrings.jf_ZERO);
            }
            }
        }
        $frameStringBuffer.append_1($end);
        return $frameStringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::java::number::LongUtil', org::allbinary::logic::java::number::LongUtil);

