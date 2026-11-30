# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_LineReader;

class org::allbinary::logic::io::LineReader is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_fileName is rw = Any;
    has $.jf_string is rw = Any;
    has $.jf_index is rw = 0;
    has $.jf_idFile is rw = Any;
    has $.jf_idData is rw = Any;

    submethod TWEAK() { $jci_LineReader or org::allbinary::logic::io::LineReader.jclinit; }

    method jclinit() {
        return if $jci_LineReader;
        $jci_LineReader = True;
    }

    method initFields_LineReader() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_index = 0;
        self;
    }
    method jinit_LineReader_1($fileName is copy) {
        self.jinit_Object_0();
        self.initFields_LineReader();
        {
            my $bytes = JR.newArray(100000, 0);
            $!jf_fileName = $fileName;
            $!jf_idFile = JR.c('org::allbinary::logic::io::AbFileInputStream').new.jinit_AbFileInputStream_1($fileName);
            $!jf_idFile.read_1($bytes);
            $!jf_string = JR.newString($bytes);
            CATCH { default {
                my $jcaughtN69261 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69261, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69261;
            $!jf_logUtil.put_4((JR.s('File: ') ~ JR.s($fileName)), self, 'LineReader', $e);
            {;
            }
                } else {
                    JR.throw($jcaughtN69261);
                }
            } }
        }
        self;
    }
    method hasNext_0() {
        {
            my $nextIndex = $!jf_string.indexOf_2(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE, $!jf_index);
            if (($nextIndex == JR.i32(-1))) {
                return False;
            }
            return True;
            CATCH { default {
                my $jcaughtN69613 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69613, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69613;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'hasNext', $e);
            {;
            }
            return False;
                } else {
                    JR.throw($jcaughtN69613);
                }
            } }
        }
    }
    method next_0() {
        {
            my $nextIndex = $!jf_string.indexOf_2(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE, $!jf_index);
            if (($nextIndex == JR.i32(-1))) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('next() should have been called first'));
            }
            my $temp = $!jf_string.substring_2($!jf_index, $nextIndex);
            $!jf_index = JR.i32($nextIndex + 1);
            return $temp;
            CATCH { default {
                my $jcaughtN69887 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69887, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69887;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'next', $e);
            {;
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69887);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::io::LineReader', org::allbinary::logic::io::LineReader);

