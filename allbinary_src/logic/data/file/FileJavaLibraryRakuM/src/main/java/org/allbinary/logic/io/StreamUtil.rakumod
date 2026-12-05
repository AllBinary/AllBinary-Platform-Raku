# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_StreamUtil;
my $jsf_StreamUtil__instance = Any;

class org::allbinary::logic::io::StreamUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StreamUtil or org::allbinary::logic::io::StreamUtil.jclinit; }

    method jclinit() {
        return if $jci_StreamUtil;
        $jci_StreamUtil = True;
        $jsf_StreamUtil__instance = JR.c('org::allbinary::logic::io::StreamUtil').new.jinit_StreamUtil_0();
    }
    method jsget_instance() is rw { $jci_StreamUtil or org::allbinary::logic::io::StreamUtil.jclinit; $jsf_StreamUtil__instance }

    method initFields_StreamUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_StreamUtil or org::allbinary::logic::io::StreamUtil.jclinit;
        return $jsf_StreamUtil__instance;
    }
    method jinit_StreamUtil_0() {
        self.jinit_Object_0();
        self.initFields_StreamUtil();
        self;
    }
    method get_3($inputStream is copy, $outputStream is copy, $buffer is copy) {
        my $len = 0;
        while (True) {
            $len = $inputStream.read_3($buffer, 0, $buffer.elems);
            if (($len != JR.i32(-1))) {
            } else {
                last;
            }
            $outputStream.write_3($buffer, 0, $len);
        }
        return $outputStream;
    }
    method getByteArray_3($inputStream is copy, $outputStream2 is copy, $byteArray is copy) {
        my $outputStream = $outputStream2;
        {
            LEAVE {
            self.close_1($outputStream);; Nil; }
            self.get_3($inputStream, $outputStream, $byteArray);
            return $outputStream.toByteArray_0();
            CATCH { default {
                my $jcaughtN69233 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69233, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69233;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69233);
                }
            } }
        }
    }
    method close_1($closeable is copy) {
        {
            if ((($closeable).defined)) {
                $closeable.close_0();
            }
            return True;
            CATCH { default {
                my $jcaughtN69504 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69504, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69504;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CLOSE, $e);
            return False;
                } else {
                    JR.throw($jcaughtN69504);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::io::StreamUtil', org::allbinary::logic::io::StreamUtil);

