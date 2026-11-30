# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseInitInfoUtil;
my $jsf_LicenseInitInfoUtil__instance = Any;

class org::allbinary::business::init::LicenseInitInfoUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_INITFILENAME is rw = Any;
    has $.jf_ABOUT is rw = Any;
    has $.jf_PRIVACY_POLICY is rw = Any;
    has $.jf_filePath is rw = Any;

    submethod TWEAK() { $jci_LicenseInitInfoUtil or org::allbinary::business::init::LicenseInitInfoUtil.jclinit; }

    method jclinit() {
        return if $jci_LicenseInitInfoUtil;
        $jci_LicenseInitInfoUtil = True;
        $jsf_LicenseInitInfoUtil__instance = JR.c('org::allbinary::business::init::LicenseInitInfoUtil').new.jinit_LicenseInitInfoUtil_0();
    }
    method jsget_instance() is rw { $jci_LicenseInitInfoUtil or org::allbinary::business::init::LicenseInitInfoUtil.jclinit; $jsf_LicenseInitInfoUtil__instance }

    method initFields_LicenseInitInfoUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_INITFILENAME = 'licenseinitdata.dat';
        $!jf_ABOUT = 'about';
        $!jf_PRIVACY_POLICY = 'privacy_policy';
        $!jf_filePath = $!jf_stringUtil.jf_EMPTY_STRING;
        self;
    }

    method jinit_LicenseInitInfoUtil_0() {
        self.jinit_Object_0();
        self.initFields_LicenseInitInfoUtil();
        self;
    }
    method getInstance_0() {
        $jci_LicenseInitInfoUtil or org::allbinary::business::init::LicenseInitInfoUtil.jclinit;
        return $jsf_LicenseInitInfoUtil__instance;
    }
    method setFilePath_1($filePath is copy) {
        $!jf_filePath = $filePath;
    }
    method write_1($initData is copy) {
        if ((JR.same($!jf_filePath, $!jf_stringUtil.jf_EMPTY_STRING))) {
            $!jf_filePath = (JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH));
        }
        {
            my $tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
            my $dataOutputStream = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstance_2($!jf_filePath, $!jf_INITFILENAME);
            my $licenseIdCrypted = $tsUtil.getByteArray_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(1).encrypt_1($initData.getLicenseId_0()));
            $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($licenseIdCrypted));
            my $numberOfLicenseServers = $initData.getNumberOfServers_0();
            $dataOutputStream.writeInt_1($numberOfLicenseServers);
            my $licenseServerCrypted = Any;
            {
                my $index = 0;
                loop (; ($index < $numberOfLicenseServers); JR.inc('INT', $index, 1)) {
                $licenseServerCrypted = $tsUtil.getByteArray_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(3).encrypt_1($initData.getServer_1($index)));
                $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($licenseServerCrypted));
            }
            }
            CATCH { default {
                my $jcaughtN71132 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71132, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71132;
            $!jf_logUtil.put_4((JR.s('Command Failed: ') ~ JR.s($!jf_INITFILENAME)), self, 'write', $e);
            JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0().delete_2($!jf_filePath, $!jf_INITFILENAME);
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71132);
                }
            } }
        }
    }
    method read_0() {
        return self.readAgain_1(0);
    }
    method readAgain_1($initializeCounter is copy) {
        my $METHOD_NAME = 'readAgain';
        if ((JR.same($!jf_filePath, $!jf_stringUtil.jf_EMPTY_STRING))) {
            $!jf_filePath = (JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH));
        }
        {
            $!jf_logUtil.putF_3((JR.s('LicenseInitInfo File: ') ~ JR.s($!jf_INITFILENAME)), self, $METHOD_NAME);
            my $fileStreamFactory = JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0();
            my $iFile = $fileStreamFactory.getFileInputStreamInstance_2($!jf_filePath, $!jf_INITFILENAME);
            if ((($iFile).defined)) {
                my $iData = JR.c('org::allbinary::logic::io::AbDataInputStream').new.jinit_AbDataInputStream_1($iFile);
                my $initInfo = JR.c('org::allbinary::business::init::LicenseInitInfo').new.jinit_LicenseInitInfo_0();
                my $decodedByteArray = JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0());
                my $licenseIdDecoded = JR.newString($decodedByteArray);
                $initInfo.setLicenseId_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(1).decrypt_1($licenseIdDecoded));
                my $numberOfLicenseServers = $iData.readInt_0();
                my $NEXT_FILE = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_NEXT).append_1(' License Server From File: ').toString_0();
                my $licenseServerDecoded = Any;
                {
                    my $index = 0;
                    loop (; ($index < $numberOfLicenseServers); JR.inc('INT', $index, 1)) {
                    $decodedByteArray = JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0());
                    $licenseServerDecoded = JR.newString($decodedByteArray);
                    $initInfo.setServer_2(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(3).decrypt_1($licenseServerDecoded), $index);
                    $!jf_logUtil.putF_3((JR.s($NEXT_FILE) ~ JR.s($initInfo.getServer_1($index))), self, $METHOD_NAME);
                }
                }
                return $initInfo;
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Could Not Load License InitInfo: ') ~ JR.s($!jf_INITFILENAME))));
            }
            CATCH { default {
                my $jcaughtN72189 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72189, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72189;
            {
                $!jf_logUtil.put_4((JR.s('Command Failed: ') ~ JR.s($!jf_INITFILENAME)), self, $METHOD_NAME, $e);
                CATCH { default {
                    my $jcaughtN73254 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN73254, JR.c('java::lang::Exception'))) {
                        my $e2 = $jcaughtN73254;
                $!jf_logUtil.put_4((JR.s('LicenseInitInfo Read Retry: ') ~ JR.s($!jf_INITFILENAME)), self, 'readAgain()', $e2);
                    } else {
                        JR.throw($jcaughtN73254);
                    }
                } }
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('LicenseInitInfo Read Error: ') ~ JR.s($!jf_INITFILENAME))));
                } else {
                    JR.throw($jcaughtN72189);
                }
            } }
        }
    }
    method getFilePath_0() {
        return $!jf_filePath;
    }
}


JR.register('org::allbinary::business::init::LicenseInitInfoUtil', org::allbinary::business::init::LicenseInitInfoUtil);

