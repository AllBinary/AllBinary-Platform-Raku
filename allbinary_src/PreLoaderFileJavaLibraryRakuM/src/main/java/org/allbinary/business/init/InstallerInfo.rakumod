# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_InstallerInfo;
my $jsf_InstallerInfo__instance = Any;
my $jsf_InstallerInfo__INITFILENAME = 'installerdata.dat';
my $jsf_InstallerInfo__PACKAGE = Any;
my $jsf_InstallerInfo__userName = Any;
my $jsf_InstallerInfo__password = Any;
my $jsf_InstallerInfo__hasRead = False;

class org::allbinary::business::init::InstallerInfo is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InstallerInfo or org::allbinary::business::init::InstallerInfo.jclinit; }

    method jclinit() {
        return if $jci_InstallerInfo;
        $jci_InstallerInfo = True;
        $jsf_InstallerInfo__instance = JR.c('org::allbinary::business::init::InstallerInfo').new.jinit_InstallerInfo_0();
        $jsf_InstallerInfo__PACKAGE = JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH;
        $jsf_InstallerInfo__userName = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $jsf_InstallerInfo__password = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method jsget_instance() is rw { $jci_InstallerInfo or org::allbinary::business::init::InstallerInfo.jclinit; $jsf_InstallerInfo__instance }
    method jsget_INITFILENAME() is rw { $jci_InstallerInfo or org::allbinary::business::init::InstallerInfo.jclinit; $jsf_InstallerInfo__INITFILENAME }
    method jsget_PACKAGE() is rw { $jci_InstallerInfo or org::allbinary::business::init::InstallerInfo.jclinit; $jsf_InstallerInfo__PACKAGE }
    method jsget_userName() is rw { $jci_InstallerInfo or org::allbinary::business::init::InstallerInfo.jclinit; $jsf_InstallerInfo__userName }
    method jsget_password() is rw { $jci_InstallerInfo or org::allbinary::business::init::InstallerInfo.jclinit; $jsf_InstallerInfo__password }
    method jsget_hasRead() is rw { $jci_InstallerInfo or org::allbinary::business::init::InstallerInfo.jclinit; $jsf_InstallerInfo__hasRead }

    method initFields_InstallerInfo() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InstallerInfo_0() {
        self.jinit_Object_0();
        self.initFields_InstallerInfo();
        self;
    }
    method write_0() {
        my $FILEABPATH = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s($jsf_InstallerInfo__PACKAGE)), $jsf_InstallerInfo__INITFILENAME);
        {
            my $newFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($FILEABPATH);
            $newFile.createNewFile_0();
            my $dataOutputStream = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($newFile);
            my $cryptedUserName = JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(1).encrypt_1(self.getUserName_0()).getBytes_0();
            my $cryptedPassword = JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(2).encrypt_1(self.getPassword_0()).getBytes_0();
            $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($cryptedUserName));
            $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($cryptedPassword));
            $jsf_InstallerInfo__hasRead = False;
            CATCH { default {
                my $jcaughtN72779 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72779, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72779;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                $!jf_logUtil.putF_3('Failed', self, 'write');
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN72779);
                }
            } }
        }
    }
    method read_0() {
        my $FILEABPATH = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s($jsf_InstallerInfo__PACKAGE)), $jsf_InstallerInfo__INITFILENAME);
        {
            my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($FILEABPATH);
            if ($file.isFile_0()) {
                my $iFile = JR.c('org::allbinary::logic::io::AbFileLocalInputStream').new.jinit_AbFileLocalInputStream_1($file);
                my $iData = JR.c('org::allbinary::logic::io::AbDataInputStream').new.jinit_AbDataInputStream_1($iFile);
                my $decryptedUserName = JR.newString(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0()));
                my $decryptedPassword = JR.newString(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0()));
                self.setUserName_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(1).decrypt_1($decryptedUserName));
                self.setPassword_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(2).decrypt_1($decryptedPassword));
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
                    $!jf_logUtil.putF_3((JR.s('Not a File - Failed Loading: ') ~ JR.s($FILEABPATH.toString_0())), self, 'read');
                }
            }
            CATCH { default {
                my $jcaughtN73486 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73486, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73486;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                $!jf_logUtil.putF_3('Failed', self, 'read');
            }
                } else {
                    JR.throw($jcaughtN73486);
                }
            } }
        }
    }
    method setHasRead_1($value is copy) {
        $jci_InstallerInfo or org::allbinary::business::init::InstallerInfo.jclinit;
        $jsf_InstallerInfo__hasRead = $value;
    }
    method setUserName_1($userName is copy) {
        $jsf_InstallerInfo__userName = $userName;
    }
    method setPassword_1($password is copy) {
        $jsf_InstallerInfo__password = $password;
    }
    method updateIfNeeded_0() {
        if ((!$jsf_InstallerInfo__hasRead)) {
            $jsf_InstallerInfo__hasRead = True;
            self.read_0();
            if (((!($jsf_InstallerInfo__userName).defined) || (!($jsf_InstallerInfo__password).defined))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
                    $!jf_logUtil.putF_3('Failed', self, 'updateIfNeeded');
                }
            }
        }
    }
    method getUserName_0() {
        self.updateIfNeeded_0();
        return $jsf_InstallerInfo__userName;
    }
    method getPassword_0() {
        self.updateIfNeeded_0();
        return $jsf_InstallerInfo__password;
    }
    method isValid_2($userName is copy, $password is copy) {
        self.updateIfNeeded_0();
        if (((((($jsf_InstallerInfo__userName).defined) && ($jsf_InstallerInfo__userName.compareTo_1($userName) == 0)) && (($jsf_InstallerInfo__password).defined)) && ($jsf_InstallerInfo__password.compareTo_1($password) == 0))) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::business::init::InstallerInfo', org::allbinary::business::init::InstallerInfo);

