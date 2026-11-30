# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::licensing::AbeLicenseInterface;
my $jci_AbeClientLicense;

class org::allbinary::logic::system::security::licensing::AbeClientLicense is java::lang::Object does org::allbinary::logic::system::security::licensing::AbeLicenseInterface {
    has $.jf_hashtable is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_servers is rw = Any;
    has $.jf_special is rw = Any;
    has $.jf_licenseType is rw = Any;

    submethod TWEAK() { $jci_AbeClientLicense or org::allbinary::logic::system::security::licensing::AbeClientLicense.jclinit; }

    method jclinit() {
        return if $jci_AbeClientLicense;
        $jci_AbeClientLicense = True;
    }

    method initFields_AbeClientLicense() {
        self;
    }
    method jinit_AbeClientLicense_1($hashtable is copy) {
        self.jinit_Object_0();
        self.initFields_AbeClientLicense();
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        my $abeClientInformationData = JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationData').getInstance_0();
        my $keyValue = $hashtable.get_1($abeClientInformationData.jf_KEY);
        if ((($keyValue).defined)) {
            if (JR.instanceOf($keyValue, Str)) {
                $!jf_hashtable.put_2($abeClientInformationData.jf_KEY, $keyValue);
            }
        }
        $!jf_id = $hashtable.get_1($abeClientInformationData.jf_LICENSEID);
        my $vector = $hashtable.get_1($abeClientInformationData.jf_LICENSESERVERS);
        $!jf_servers = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_servers.add_1($vector.get_1($index));
        }
        }
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        self.setSpecial_1($stringUtil.getNonNull_1($hashtable.get_1($abeClientInformationData.jf_SPECIAL)));
        my $licenseTypeString = $stringUtil.getNonNull_1($hashtable.get_1($abeClientInformationData.jf_LICENSE_TYPE));
        $!jf_licenseType = JR.c('org::allbinary::logic::system::security::licensing::LicenseTypeFactory').getInstance_0().getInstance_1($licenseTypeString);
        self;
    }
    method hasRequiredKeys_1($resultHashtable is copy) {
        $jci_AbeClientLicense or org::allbinary::logic::system::security::licensing::AbeClientLicense.jclinit;
        my $abeClientInformationData = JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationData').getInstance_0();
        if (((($resultHashtable.containsKey_1($abeClientInformationData.jf_LICENSEID) && $resultHashtable.containsKey_1($abeClientInformationData.jf_LICENSESERVERS)) && $resultHashtable.containsKey_1($abeClientInformationData.jf_KEY)) && $resultHashtable.containsKey_1($abeClientInformationData.jf_LICENSE_TYPE))) {
            return True;
        } else {
            return False;
        }
    }
    method hasKey_0() {
        return self.isValid_0();
    }
    method getKey_1($keyName is copy) {
        return $!jf_hashtable.get_1($keyName);
    }
    method getLicenseId_0() {
        return $!jf_id;
    }
    method getServers_0() {
        return $!jf_servers;
    }
    method isValid_0() {
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ((!$stringValidationUtil.isEmpty_1(self.getKey_1(JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationData').getInstance_0().jf_KEY)))) {
            return True;
        }
        return False;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $BREAK = '<br/>';
        $stringBuffer.append_1('License Id: ');
        $stringBuffer.append_1(self.getLicenseId_0());
        $stringBuffer.append_1($BREAK);
        $stringBuffer.append_1('Is Valid: ');
        $stringBuffer.appendboolean_1(self.isValid_0());
        $stringBuffer.append_1($BREAK);
        $stringBuffer.append_1('Keys: ');
        $stringBuffer.append_1($!jf_hashtable.toString_0());
        $stringBuffer.append_1($BREAK);
        my $serverVector = self.getServers_0();
        my $size = $serverVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $nextServerString = $serverVector.get_1($index);
            $stringBuffer.append_1('Server: ');
            $stringBuffer.append_1($nextServerString);
            $stringBuffer.append_1($BREAK);
        }
        }
        return $stringBuffer.toString_0();
    }
    method setSpecial_1($special is copy) {
        $!jf_special = $special;
    }
    method getSpecial_0() {
        return $!jf_special;
    }
    method getLicenseType_0() {
        return $!jf_licenseType;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::AbeClientLicense', org::allbinary::logic::system::security::licensing::AbeClientLicense);

