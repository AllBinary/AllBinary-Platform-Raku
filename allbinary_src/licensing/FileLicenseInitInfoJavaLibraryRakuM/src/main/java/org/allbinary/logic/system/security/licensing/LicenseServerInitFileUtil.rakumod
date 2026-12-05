# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseServerInitFileUtil;

class org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_NULL_OUTPUT_STREAM is rw = Any;

    submethod TWEAK() { $jci_LicenseServerInitFileUtil or org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil.jclinit; }

    method jclinit() {
        return if $jci_LicenseServerInitFileUtil;
        $jci_LicenseServerInitFileUtil = True;
    }

    method initFields_LicenseServerInitFileUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_NULL_OUTPUT_STREAM = JR.c('org::allbinary::logic::io::file::SimpleFileUtil').nullOutputStream_0();
        self;
    }

    method jinit_LicenseServerInitFileUtil_0() {
        self.jinit_Object_0();
        self.initFields_LicenseServerInitFileUtil();
        self;
    }
    method init_0() {
        {
            my $filePath = JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().jf_INITFILENAME;
            JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().setFilePath_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            if (JR.c('org::allbinary::logic::io::file::FileFactory').getInstance_0().isFile_1($filePath)) {
                $!jf_logUtil.putF_3('Using Existing License File', self, $!jf_commonStrings.jf_INIT);
            } else {
                self.write_0();
            }
            CATCH { default {
                my $jcaughtN71245 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71245, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71245;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN71245);
                }
            } }
        }
    }
    method write_0() {
        my $fileOutputStream = $!jf_NULL_OUTPUT_STREAM;
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($fileOutputStream);; Nil; }
            my $resourceUtil = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0();
            my $filePath = JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().jf_INITFILENAME;
            my $inputStream = $resourceUtil.getResourceAsStream_1($filePath);
            $!jf_logUtil.putF_3('Writing Default License File', self, $!jf_commonStrings.jf_INIT);
            my $fileStreamFactory = JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0();
            $fileOutputStream = $fileStreamFactory.getFileOutputStreamInstance_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $filePath);
            my $b = 0;
            my $index = 0;
            while (True) {
                $b = $inputStream.read_0();
                if (($b == JR.i32(-1))) {
                    last;
                }
                $fileOutputStream.write_1($b);
                JR.inc('INT', $index, 1);
            }
            $!jf_logUtil.putF_3((JR.s('Wrote Bytes: ') ~ JR.str($index)), self, $!jf_commonStrings.jf_INIT);
            $fileOutputStream.flush_0();
            CATCH { default {
                my $jcaughtN71670 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71670, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71670;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN71670);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil', org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil);

