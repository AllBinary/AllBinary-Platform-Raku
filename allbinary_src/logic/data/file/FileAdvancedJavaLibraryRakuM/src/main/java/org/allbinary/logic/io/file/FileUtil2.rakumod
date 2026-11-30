# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileUtil2;
my $jsf_FileUtil2__instance = Any;

class org::allbinary::logic::io::file::FileUtil2 is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_streamUtil is rw = Any;

    submethod TWEAK() { $jci_FileUtil2 or org::allbinary::logic::io::file::FileUtil2.jclinit; }

    method jclinit() {
        return if $jci_FileUtil2;
        $jci_FileUtil2 = True;
        $jsf_FileUtil2__instance = JR.c('org::allbinary::logic::io::file::FileUtil2').new.jinit_FileUtil2_0();
    }
    method jsget_instance() is rw { $jci_FileUtil2 or org::allbinary::logic::io::file::FileUtil2.jclinit; $jsf_FileUtil2__instance }

    method initFields_FileUtil2() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_streamUtil = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_FileUtil2 or org::allbinary::logic::io::file::FileUtil2.jclinit;
        return $jsf_FileUtil2__instance;
    }
    method jinit_FileUtil2_0() {
        self.jinit_Object_0();
        self.initFields_FileUtil2();
        self;
    }
    method loadFileAsList_3($file is copy, $max is copy, $byteArray1 is copy) {
        my $inputStream = Any;
        {
            $inputStream = JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($file);
            CATCH { default {
                my $jcaughtN70924 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70924, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70924;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_ADD, $e);
                } else {
                    JR.throw($jcaughtN70924);
                }
            } }
        }
        return JR.c('org::allbinary::logic::io::file::SimpleFileUtil').getInstance_0().loadFileAsList_3($inputStream, $max, $byteArray1);
    }
}


JR.register('org::allbinary::logic::io::file::FileUtil2', org::allbinary::logic::io::file::FileUtil2);

