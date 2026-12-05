# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.registration
use v6.d;
need JR;
need java::lang::Object;
my $jci_RegistrationConfiguration;
my $jsf_RegistrationConfiguration__SINGLETON = Any;

class org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_registrationCode is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_FILE is rw = Any;

    submethod TWEAK() { $jci_RegistrationConfiguration or org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration.jclinit; }

    method jclinit() {
        return if $jci_RegistrationConfiguration;
        $jci_RegistrationConfiguration = True;
        $jsf_RegistrationConfiguration__SINGLETON = JR.c('org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration').new.jinit_RegistrationConfiguration_0();
    }
    method jsget_SINGLETON() is rw { $jci_RegistrationConfiguration or org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration.jclinit; $jsf_RegistrationConfiguration__SINGLETON }

    method initFields_RegistrationConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_registrationCode = 'No Registration Code';
        $!jf_NAME = 'registrationid';
        $!jf_FILE = 'Registration.dat';
        self;
    }
    method jinit_RegistrationConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_RegistrationConfiguration();
        {
            if (JR.c('org::allbinary::logic::io::file::FileFactory').getInstance_0().isFile_1($!jf_FILE)) {
                self.read_0();
            } else {
                self.write_0();
            }
            CATCH { default {
                my $jcaughtN70791 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70791, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70791;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN70791);
                }
            } }
        }
        self;
    }
    method getInstance_0() {
        $jci_RegistrationConfiguration or org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration.jclinit;
        return $jsf_RegistrationConfiguration__SINGLETON;
    }
    method read_0() {
        my $fileInputStreamFactory = JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0();
        my $fileInputStream = $fileInputStreamFactory.getFileInputStreamInstance_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $!jf_FILE);
        my $dataInputStream = JR.c('java::io::DataInputStream').new.jinit_DataInputStream_1($fileInputStream);
        self.setRegistrationCode_1($dataInputStream.readUTF_0());
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Read Configuration: ').append_1(self.toString_0()).toString_0(), self, 'read');
    }
    method write_0() {
        my $dataOutputStream = Any;
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($dataOutputStream);; Nil; }
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Write Configuration: ').append_1(self.toString_0()).toString_0(), self, 'write');
            my $fileInputStreamFactory = JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0();
            my $fileOutputStream = $fileInputStreamFactory.getFileOutputStreamInstance_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $!jf_FILE);
            $dataOutputStream = JR.c('org::allbinary::logic::io::AbDataOutputStream').new.jinit_AbDataOutputStream_1($fileOutputStream);
            $dataOutputStream.writeUTF_1(self.getRegistrationCode_0());
            $dataOutputStream.flush_0();
        }
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Registration Code: ').append_1(self.getRegistrationCode_0()).toString_0();
    }
    method setRegistrationCode_1($registrationCode is copy) {
        $!jf_registrationCode = $registrationCode;
    }
    method getRegistrationCode_0() {
        return $!jf_registrationCode;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration', org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration);

