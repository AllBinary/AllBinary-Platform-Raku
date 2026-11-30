# Generated Code Do Not Modify
# package org.allbinary.bundle.logic.system.loader
use v6.d;
need JR;
need java::lang::Object;
my $jci_CryptService;

class org::allbinary::bundle::logic::system::loader::CryptService is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_abCryptUtil is rw = Any;

    submethod TWEAK() { $jci_CryptService or org::allbinary::bundle::logic::system::loader::CryptService.jclinit; }

    method jclinit() {
        return if $jci_CryptService;
        $jci_CryptService = True;
    }

    method initFields_CryptService() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_abCryptUtil = JR.c('org::allbinary::logic::system::security::AbCryptUtil').getInstance_0();
        self;
    }
    method jinit_CryptService_0() {
        self.jinit_Object_0();
        self.initFields_CryptService();
        JR.c('org::allbinary::globals::Globals').getInstance_0().init_2(JR.getClass(self).getClassLoader_0(), './');
        $!jf_logUtil.putF_3((JR.s('Set Globals: ') ~ JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    method getDecryptedInputStream_3($abeClientInformation is copy, $name is copy, $inputStream is copy) {
        {
            my $key = JR.c('org::allbinary::logic::system::security::AbKeys').getInstance_0().getKey_2($abeClientInformation, $name);
            my $decrypted = $!jf_abCryptUtil.decrypt_2($inputStream, $key);
            return JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($decrypted);
            CATCH { default {
                my $jcaughtN70495 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70495, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70495;
            self.showLicenseDialog_2($abeClientInformation, $e);
                } elsif (JR.instanceOf($jcaughtN70495, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70495;
            self.showLicenseDialog_2($abeClientInformation, $e);
                } else {
                    JR.throw($jcaughtN70495);
                }
            } }
        }
        return Any;
    }
    method showLicenseDialog_2($abeClientInformation is copy, $e is copy) {
        {
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_INIT, $e);
            my $basicTextJDialog = JR.c('org::allbinary::gui::dialog::BasicTextJDialog').new.jinit_BasicTextJDialog_1($e.getMessage_0());
            {
                my $abeLicenseInterface = JR.c('org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory').getInstance_0().getLicenseInstance_1($abeClientInformation);
                if ((!JR.same($abeLicenseInterface, JR.c('org::allbinary::logic::system::security::licensing::AbeNoLicense').getInstance_0()))) {
                    if ($abeLicenseInterface.isValid_0()) {
                        $basicTextJDialog.setText_1('Subscription Invalid');
                    }
                }
                CATCH { default {
                    my $jcaughtN71074 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN71074, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                        my $e2 = $jcaughtN71074;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_INIT, $e2);
                    } else {
                        JR.throw($jcaughtN71074);
                    }
                } }
            }
            $basicTextJDialog.addCloseListener_1(JR.c('org::allbinary::gui::dialog::ExitCloseListener').new.jinit_ExitCloseListener_0());
            $basicTextJDialog.setVisible_1(True);
            CATCH { default {
                my $jcaughtN70926 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70926, JR.c('java::lang::Exception'))) {
                    my $e3 = $jcaughtN70926;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_INIT, $e3);
                } else {
                    JR.throw($jcaughtN70926);
                }
            } }
        }
    }
}


JR.register('org::allbinary::bundle::logic::system::loader::CryptService', org::allbinary::bundle::logic::system::loader::CryptService);

