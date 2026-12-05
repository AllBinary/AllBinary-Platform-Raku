# Generated Code Do Not Modify
# package org.allbinary.business.init.db
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::init::db::DbConnectionInfo;
my $jci_DbInitInfo;

class org::allbinary::business::init::db::DbInitInfo is org::allbinary::business::init::db::DbConnectionInfo {
    has $.jf_commonStrings is rw = Any;
    has $.jf_directory is rw = Any;
    has $.jf_httpData is rw = Any;
    has $.jf_GET_URL is rw = Any;
    has $.jf_PACKAGE is rw = Any;
    has $.jf_initFileName is rw = Any;
    has $.jf_hasRead is rw = False;

    submethod TWEAK() { $jci_DbInitInfo or org::allbinary::business::init::db::DbInitInfo.jclinit; }

    method jclinit() {
        return if $jci_DbInitInfo;
        $jci_DbInitInfo = True;
        org::allbinary::business::init::db::DbConnectionInfo.jclinit;
    }

    method initFields_DbInitInfo() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_directory = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0();
        $!jf_httpData = JR.c('org::allbinary::logic::communication::http::HttpData').getInstance_0();
        $!jf_GET_URL = 'getUrl';
        $!jf_PACKAGE = JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_DBINITPATH;
        $!jf_hasRead = False;
        self;
    }
    method jinit_DbInitInfo_2($initFileName is copy, $read is copy) {
        self.jinit_DbConnectionInfo_0();
        self.initFields_DbInitInfo();
        $!jf_initFileName = $initFileName;
        if ($read) {
            self.updateIfNeeded_0();
        } else {
            self.setHasRead_1(True);
        }
        self;
    }
    method getUrl_0() {
        my $url = self.org::allbinary::business::init::db::DbConnectionInfo::getUrl_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s($!jf_httpData.jf_URL_LABEL) ~ JR.s($url)), self, $!jf_GET_URL);
        }
        return $url;
    }
    method write_0() {
        my $PATH = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($!jf_PACKAGE)), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_directory.create_1($PATH);
        my $FILEABPATH = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($!jf_PACKAGE)), $!jf_initFileName);
        {
            my $newFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($FILEABPATH);
            $newFile.createNewFile_0();
            my $dataOutputStream = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($newFile);
            {
                LEAVE {
                JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($dataOutputStream);; Nil; }
                my $cryptedJdbcDriver = JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(1).encrypt_1(self.getJdbcDriver_0()).getBytes_0();
                my $cryptedName = JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(2).encrypt_1(self.getName_0()).getBytes_0();
                my $cryptedUserName = JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(3).encrypt_1(self.getUserName_0()).getBytes_0();
                my $cryptedPassword = JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(4).encrypt_1(self.getPassword_0()).getBytes_0();
                my $cryptedSchema = JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(5).encrypt_1(self.getSchema_0()).getBytes_0();
                my $cryptedServer = JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(6).encrypt_1(self.getServer_0()).getBytes_0();
                my $cryptedPort = JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(7).encrypt_1(self.getPort_0()).getBytes_0();
                $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($cryptedJdbcDriver));
                $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($cryptedName));
                $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($cryptedUserName));
                $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($cryptedPassword));
                $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($cryptedSchema));
                $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($cryptedServer));
                $dataOutputStream.writeUTF_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($cryptedPort));
                $!jf_hasRead = False;
            }
            CATCH { default {
                my $jcaughtN73539 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73539, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73539;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4((JR.s('Failed Write: ') ~ JR.s($FILEABPATH.toString_0())), self, 'write', $e);
            }
                } else {
                    JR.throw($jcaughtN73539);
                }
            } }
        }
    }
    method load_0() {
        my $FILEABPATH = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($!jf_PACKAGE)), $!jf_initFileName);
        {
            my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($FILEABPATH);
            if ($file.isFile_0()) {
                my $iFile = JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($file);
                my $iData = JR.c('org::allbinary::logic::io::AbDataInputStream').new.jinit_AbDataInputStream_1($iFile);
                {
                    LEAVE {
                    JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($iData);; Nil; }
                    my $decryptedJdbcDriver = JR.newString(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0()));
                    my $decryptedName = JR.newString(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0()));
                    my $decryptedUserName = JR.newString(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0()));
                    my $decryptedPassword = JR.newString(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0()));
                    my $decryptedSchema = JR.newString(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0()));
                    my $decryptedServer = JR.newString(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0()));
                    my $decryptedPort = JR.newString(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($iData.readUTF_0()));
                    self.setJdbcDriver_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(1).decrypt_1($decryptedJdbcDriver));
                    self.setName_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(2).decrypt_1($decryptedName));
                    self.setUserName_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(3).decrypt_1($decryptedUserName));
                    self.setPassword_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(4).decrypt_1($decryptedPassword));
                    self.setSchema_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(5).decrypt_1($decryptedSchema));
                    self.setServer_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(6).decrypt_1($decryptedServer));
                    self.setPort_1(JR.c('org::allbinary::logic::system::security::crypt::WeakCrypt').new.jinit_WeakCrypt_1(7).decrypt_1($decryptedPort));
                    my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
                }
            } else {
                $!jf_hasRead = False;
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Not a File - Failed Loading: ') ~ JR.s($FILEABPATH.toString_0())), self, $!jf_commonStrings.jf_LOAD);
                }
            }
            CATCH { default {
                my $jcaughtN75007 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75007, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75007;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4((JR.s('Failed Loading: ') ~ JR.s($FILEABPATH.toString_0())), self, $!jf_commonStrings.jf_LOAD, $e);
            }
                } else {
                    JR.throw($jcaughtN75007);
                }
            } }
        }
    }
    method setHasRead_1($value is copy) {
        $!jf_hasRead = $value;
    }
    method updateIfNeeded_0() {
        {
            if ((!$!jf_hasRead)) {
                $!jf_hasRead = True;
                self.load_0();
            }
            CATCH { default {
                my $jcaughtN76750 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76750, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76750;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, self, 'updateIfNeeded', $e);
            }
                } else {
                    JR.throw($jcaughtN76750);
                }
            } }
        }
    }
    method getName_0() {
        self.updateIfNeeded_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Name: ') ~ JR.s(self.org::allbinary::business::init::db::DbConnectionInfo::getName_0())), self, 'getName');
        }
        return self.org::allbinary::business::init::db::DbConnectionInfo::getName_0();
    }
    method getUserName_0() {
        self.updateIfNeeded_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADER)) {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Name: ') ~ JR.str(self.org::allbinary::business::init::db::DbConnectionInfo::getUserName_0())), self, 'getUserName');
        }
        return self.org::allbinary::business::init::db::DbConnectionInfo::getUserName_0();
    }
    method getPassword_0() {
        self.updateIfNeeded_0();
        return self.org::allbinary::business::init::db::DbConnectionInfo::getPassword_0();
    }
    method getSchema_0() {
        self.updateIfNeeded_0();
        return self.org::allbinary::business::init::db::DbConnectionInfo::getSchema_0();
    }
    method getServer_0() {
        self.updateIfNeeded_0();
        return self.org::allbinary::business::init::db::DbConnectionInfo::getServer_0();
    }
    method getPort_0() {
        self.updateIfNeeded_0();
        return self.org::allbinary::business::init::db::DbConnectionInfo::getPort_0();
    }
}


JR.register('org::allbinary::business::init::db::DbInitInfo', org::allbinary::business::init::db::DbInitInfo);

