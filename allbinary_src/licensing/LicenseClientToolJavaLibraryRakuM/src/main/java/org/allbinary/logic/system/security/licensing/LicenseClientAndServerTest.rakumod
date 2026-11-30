# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseClientAndServerTest;

class org::allbinary::logic::system::security::licensing::LicenseClientAndServerTest is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_vector is rw = Any;

    submethod TWEAK() { $jci_LicenseClientAndServerTest or org::allbinary::logic::system::security::licensing::LicenseClientAndServerTest.jclinit; }

    method jclinit() {
        return if $jci_LicenseClientAndServerTest;
        $jci_LicenseClientAndServerTest = True;
    }

    method initFields_LicenseClientAndServerTest() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_vector = JR.c('org::allbinary::logic::system::security::licensing::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_LicenseClientAndServerTest_1($options is copy) {
        self.jinit_Object_0();
        self.initFields_LicenseClientAndServerTest();
        JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().setFilePath_1((JR.s(JR.c('org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo').jsget_PATH) ~ JR.s(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH)));
        {
            my $index = 1;
            loop (; ($index < $options.elems); JR.inc('INT', $index, 1)) {
            $!jf_vector.add_1($options[$index]);
        }
        }
        if (($options.elems < 2)) {
            my $file = JR.c('java::io::File').new.jinit_File_1((JR.s(JR.c('org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo').jsget_PATH) ~ JR.s('testlicenseservers.txt')));
            my $reader = JR.c('java::io::FileReader').new.jinit_FileReader_1($file);
            my $lineNumberReader = JR.c('java::io::LineNumberReader').new.jinit_LineNumberReader_1($reader);
            while ($lineNumberReader.ready_0()) {
                $!jf_vector.add_1($lineNumberReader.readLine_0());
            }
        }
        self;
    }
    method test_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $list = JR.c('org::allbinary::logic::system::security::licensing::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $TESTING = 'Testing with new licence:<br/>';
            my $PROCESSING = 'Processing: <br/>';
            my $END = '<br/>End<br/>';
            my $RESULT = 'Test Result: ';
            my $size = $!jf_vector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $stringBuffer.append_1($TESTING);
                my $serverName = $!jf_vector.get_1($index);
                {
                    my $licenseInitInfo = JR.c('org::allbinary::business::init::LicenseInitInfo').new.jinit_LicenseInitInfo_0();
                    $licenseInitInfo.addServer_1($serverName);
                    JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().write_1($licenseInitInfo);
                    my $abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterfaceFactory').getInstance_0();
                    my $xmlRpcAbeLicenseClient = JR.c('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient').new.jinit_XmlRpcAbeLicenseRetrievalClient_1($abeClientInformation);
                    my $abeLicenseInterface = $xmlRpcAbeLicenseClient.get_1(Any);
                    if ((($abeLicenseInterface).defined)) {
                        $stringBuffer.append_1($PROCESSING);
                        $stringBuffer.append_1($abeLicenseInterface.toString_0());
                    }
                    $stringBuffer.append_1($END);
                    $!jf_logUtil.putF_3((JR.s($RESULT) ~ JR.s($stringBuffer.toString_0())), self, 'test');
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    CATCH { default {
                        my $jcaughtN70439 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN70439, JR.c('java::lang::Exception'))) {
                            my $e = $jcaughtN70439;
                    $list.add_1($serverName);
                    $!jf_logUtil.put_4((JR.s('Test Error: ') ~ JR.s($stringBuffer.toString_0())), self, 'test', $e);
                        } else {
                            JR.throw($jcaughtN70439);
                        }
                    } }
                }
            }
            }
            $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Total Servers Failed: ') ~ JR.str($list.size_0()))) ~ JR.s(' Failed Servers: '))) ~ JR.s($list.toString_0())), self, 'test');
            CATCH { default {
                my $jcaughtN70083 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70083, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70083;
            $!jf_logUtil.put_4((JR.s('Test Error: ') ~ JR.s($stringBuffer.toString_0())), self, 'test', $e);
                } else {
                    JR.throw($jcaughtN70083);
                }
            } }
        }
    }
    method main_1($args is copy) {
        $jci_LicenseClientAndServerTest or org::allbinary::logic::system::security::licensing::LicenseClientAndServerTest.jclinit;
        {
            my $licensingTest = JR.c('org::allbinary::logic::system::security::licensing::LicenseClientAndServerTest').new.jinit_LicenseClientAndServerTest_1($args);
            $licensingTest.test_0();
            CATCH { default {
                my $jcaughtN71361 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71361, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71361;
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            $logUtil.put_4(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EXCEPTION, 'main()', 'main()', $e);
                } else {
                    JR.throw($jcaughtN71361);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LicenseClientAndServerTest', org::allbinary::logic::system::security::licensing::LicenseClientAndServerTest);

