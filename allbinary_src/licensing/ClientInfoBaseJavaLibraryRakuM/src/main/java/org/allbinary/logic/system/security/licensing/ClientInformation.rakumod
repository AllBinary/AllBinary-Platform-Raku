# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::licensing::AbeClientInformationInterface;
my $jci_ClientInformation;

class org::allbinary::logic::system::security::licensing::ClientInformation is java::lang::Object does org::allbinary::logic::system::security::licensing::AbeClientInformationInterface {
    has $.jf_operatingSystemInterface is rw = Any;
    has $.jf_tsUtil is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_shortName is rw = Any;
    has $.jf_version is rw = Any;
    has $.jf_specialName is rw = Any;
    has $.jf_hardSale is rw = False;
    has $.jf_licenseId is rw = Any;
    has $.jf_licenseServers is rw = Any;

    submethod TWEAK() { $jci_ClientInformation or org::allbinary::logic::system::security::licensing::ClientInformation.jclinit; }

    method jclinit() {
        return if $jci_ClientInformation;
        $jci_ClientInformation = True;
    }

    method initFields_ClientInformation() {
        $!jf_operatingSystemInterface = JR.c('org::allbinary::logic::system::os::NoOperatingSystem').jsget_NO_OPERATING_SYSTEM;
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_hardSale = True;
        $!jf_licenseId = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_licenseServers = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        self;
    }
    method jinit_ClientInformation_4($name is copy, $version is copy, $specialName is copy, $shortName is copy) {
        self.jinit_Object_0();
        self.initFields_ClientInformation();
        $!jf_name = $name;
        $!jf_version = $version;
        $!jf_specialName = $specialName;
        $!jf_shortName = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($shortName).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_UNDERSCORE).append_1($version).toString_0();
        self.init_0();
        self;
    }
    method init_0() {
    }
    method getOperatingSystemInterface_0() {
        return $!jf_operatingSystemInterface;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getSpecialName_0() {
        return $!jf_specialName;
    }
    method getVersion_0() {
        return $!jf_version;
    }
    method getLicenseId_0() {
        return $!jf_licenseId;
    }
    method getLicenseServers_0() {
        return $!jf_licenseServers;
    }
    method getLicenseServer_1($index is copy) {
        return $!jf_licenseServers.jf_objectArray[$index];
    }
    method getNumberOfLicenseServers_0() {
        return $!jf_licenseServers.size_0();
    }
    method toHashtable_0() {
        my $abeClientInformationData = JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationData').getInstance_0();
        my $genericOperatingSystem = self.getOperatingSystemInterface_0();
        my $clientInfoHashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $clientInfoHashtable.put_2($abeClientInformationData.jf_NAME, $!jf_name);
        $clientInfoHashtable.put_2($abeClientInformationData.jf_VERSION, $!jf_version);
        $clientInfoHashtable.put_2($abeClientInformationData.jf_SPECIALNAME, $!jf_specialName);
        $clientInfoHashtable.put_2($abeClientInformationData.jf_LICENSEID, self.getLicenseId_0());
        $clientInfoHashtable.put_2($abeClientInformationData.jf_OSNAME, $genericOperatingSystem.getName_0());
        $clientInfoHashtable.put_2($abeClientInformationData.jf_OSARCH, $genericOperatingSystem.getArch_0());
        $clientInfoHashtable.put_2($abeClientInformationData.jf_OSVERSION, $genericOperatingSystem.getVersion_0());
        $clientInfoHashtable.put_2($abeClientInformationData.jf_OS, $genericOperatingSystem.toString_0());
        my $hardwareInterface = JR.c('org::allbinary::logic::system::hardware::SystemHardwareFactory').getInstance_0().getInstance_1($genericOperatingSystem);
        my $hardwareString = $hardwareInterface.toString_0();
        $clientInfoHashtable.put_2($abeClientInformationData.jf_HARDWARE, $hardwareString);
        return $clientInfoHashtable;
    }
    method isSameId_1($alicenseId is copy) {
        if (($!jf_tsUtil.compareTo_2(self.getLicenseId_0(), $alicenseId) == 0)) {
            return True;
        } else {
            return False;
        }
    }
    method isLargerOrDifferentServerList_1($list is copy) {
        my $size = JR.i32($list.size_0() - 1);
        my $currentSize = JR.i32($!jf_licenseServers.size_0() - 1);
        if (($size > $currentSize)) {
            return True;
        }
        {
            my $index = $size;
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $newServerName = $list.jf_objectArray[$index];
            {
                my $index2 = $currentSize;
                loop (; ($index2 >= 0); JR.inc('INT', $index2, -1)) {
                my $nextOldServerName = $!jf_licenseServers.jf_objectArray[$index];
                if (($!jf_tsUtil.compareTo_2($newServerName, $nextOldServerName) != 0)) {
                    return True;
                }
            }
            }
        }
        }
        return False;
    }
    method setHardSale_1($hardSale is copy) {
        $!jf_hardSale = $hardSale;
    }
    method isHardSale_0() {
        return $!jf_hardSale;
    }
    method setOperatingSystemInterface_1($operatingSystemInterface is copy) {
        $!jf_operatingSystemInterface = $operatingSystemInterface;
    }
    method setLicenseId_1($licenseId is copy) {
        $!jf_licenseId = $licenseId;
    }
    method setLicenseServers_1($licenseServers is copy) {
        $!jf_licenseServers = $licenseServers;
    }
    method toShortString_0() {
        return $!jf_shortName;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::ClientInformation', org::allbinary::logic::system::security::licensing::ClientInformation);

