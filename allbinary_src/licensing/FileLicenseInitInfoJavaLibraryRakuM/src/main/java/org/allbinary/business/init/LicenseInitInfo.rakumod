# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseInitInfo;

class org::allbinary::business::init::LicenseInitInfo is java::lang::Object {
    has $.jf_id is rw = Any;
    has $.jf_serverVector is rw = Any;

    submethod TWEAK() { $jci_LicenseInitInfo or org::allbinary::business::init::LicenseInitInfo.jclinit; }

    method jclinit() {
        return if $jci_LicenseInitInfo;
        $jci_LicenseInitInfo = True;
    }

    method initFields_LicenseInitInfo() {
        $!jf_id = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_serverVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_LicenseInitInfo_0() {
        self.jinit_Object_0();
        self.initFields_LicenseInitInfo();
        self;
    }
    method getLicenseId_0() {
        return $!jf_id;
    }
    method getServer_1($index is copy) {
        return $!jf_serverVector.jf_objectArray[$index];
    }
    method getNumberOfServers_0() {
        return $!jf_serverVector.size_0();
    }
    method setLicenseId_1($value is copy) {
        $!jf_id = $value;
    }
    method clearServers_0() {
        $!jf_serverVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method setServer_2($value is copy, $index is copy) {
        $!jf_serverVector.addAt_2($index, $value);
    }
    method addServer_1($value is copy) {
        $!jf_serverVector.add_1($value);
    }
    method getServerList_0() {
        return $!jf_serverVector;
    }
    method setServerList_1($servers is copy) {
        if ((JR.same(JR.c('org::allbinary::debug::DebugFactory').getInstance_0(), JR.c('org::allbinary::debug::NoDebug').getInstance_0()))) {
            $!jf_serverVector = $servers;
        }
    }
}


JR.register('org::allbinary::business::init::LicenseInitInfo', org::allbinary::business::init::LicenseInitInfo);

