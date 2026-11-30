# Generated Code Do Not Modify
# package org.allbinary.logic.system.security
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbKeys;
my $jsf_AbKeys__instance = Any;

class org::allbinary::logic::system::security::AbKeys is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AbKeys or org::allbinary::logic::system::security::AbKeys.jclinit; }

    method jclinit() {
        return if $jci_AbKeys;
        $jci_AbKeys = True;
        $jsf_AbKeys__instance = JR.c('org::allbinary::logic::system::security::AbKeys').new.jinit_AbKeys_0();
    }
    method jsget_instance() is rw { $jci_AbKeys or org::allbinary::logic::system::security::AbKeys.jclinit; $jsf_AbKeys__instance }

    method initFields_AbKeys() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_AbKeys or org::allbinary::logic::system::security::AbKeys.jclinit;
        return $jsf_AbKeys__instance;
    }
    method jinit_AbKeys_0() {
        self.jinit_Object_0();
        self.initFields_AbKeys();
        self;
    }
    method getKey_2($abeClientInformation is copy, $keyName is copy) {
        {
            $!jf_logUtil.putF_3((JR.s('Getting Key: ') ~ JR.s($keyName)), self, 'getKey');
            if ((((($keyName.compareTo_1('DirectX 8') == 0) || ($keyName.compareTo_1('DirectX') == 0)) || ($keyName.compareTo_1('Low Level') == 0)) || ($keyName.compareTo_1('System Drivers') == 0))) {
                return 'Temp For Input Library';
            }
            return JR.c('org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory').getInstance_0().getLicenseInstance_1($abeClientInformation).getKey_1($keyName);
            CATCH { default {
                my $jcaughtN68330 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68330, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN68330;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN68330, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68330;
            $!jf_logUtil.put_4('Licensing Failure', self, 'getKey()', $e);
            JR.throw(JR.c('org::allbinary::logic::system::security::licensing::LicensingException').new.jinit_LicensingException_1('Unknown License Failure'));
                } else {
                    JR.throw($jcaughtN68330);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::AbKeys', org::allbinary::logic::system::security::AbKeys);

