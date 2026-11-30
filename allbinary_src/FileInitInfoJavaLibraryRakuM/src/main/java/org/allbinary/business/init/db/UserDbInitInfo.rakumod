# Generated Code Do Not Modify
# package org.allbinary.business.init.db
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::init::db::DbInitInfo;
my $jci_UserDbInitInfo;
my $jsf_UserDbInitInfo__INITFILE = 'userdbinitdata.dat';

class org::allbinary::business::init::db::UserDbInitInfo is org::allbinary::business::init::db::DbInitInfo {

    submethod TWEAK() { $jci_UserDbInitInfo or org::allbinary::business::init::db::UserDbInitInfo.jclinit; }

    method jclinit() {
        return if $jci_UserDbInitInfo;
        $jci_UserDbInitInfo = True;
        org::allbinary::business::init::db::DbInitInfo.jclinit;
    }
    method jsget_INITFILE() is rw { $jci_UserDbInitInfo or org::allbinary::business::init::db::UserDbInitInfo.jclinit; $jsf_UserDbInitInfo__INITFILE }

    method initFields_UserDbInitInfo() {
        self;
    }
    method jinit_UserDbInitInfo_0() {
        self.jinit_DbInitInfo_2($jsf_UserDbInitInfo__INITFILE, True);
        self.initFields_UserDbInitInfo();
        self;
    }
    method jinit_UserDbInitInfo_1($read is copy) {
        self.jinit_DbInitInfo_2($jsf_UserDbInitInfo__INITFILE, $read);
        self.initFields_UserDbInitInfo();
        self;
    }
}


JR.register('org::allbinary::business::init::db::UserDbInitInfo', org::allbinary::business::init::db::UserDbInitInfo);

