# Generated Code Do Not Modify
# package org.allbinary.business.init.db
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::init::db::DbInitInfo;
my $jci_LogDbInitInfo;
my $jsf_LogDbInitInfo__INITFILE = 'logdbinitdata.dat';

class org::allbinary::business::init::db::LogDbInitInfo is org::allbinary::business::init::db::DbInitInfo {

    submethod TWEAK() { $jci_LogDbInitInfo or org::allbinary::business::init::db::LogDbInitInfo.jclinit; }

    method jclinit() {
        return if $jci_LogDbInitInfo;
        $jci_LogDbInitInfo = True;
        org::allbinary::business::init::db::DbInitInfo.jclinit;
    }
    method jsget_INITFILE() is rw { $jci_LogDbInitInfo or org::allbinary::business::init::db::LogDbInitInfo.jclinit; $jsf_LogDbInitInfo__INITFILE }

    method initFields_LogDbInitInfo() {
        self;
    }
    method jinit_LogDbInitInfo_0() {
        self.jinit_DbInitInfo_2($jsf_LogDbInitInfo__INITFILE, True);
        self.initFields_LogDbInitInfo();
        self;
    }
    method jinit_LogDbInitInfo_1($read is copy) {
        self.jinit_DbInitInfo_2($jsf_LogDbInitInfo__INITFILE, $read);
        self.initFields_LogDbInitInfo();
        self;
    }
}


JR.register('org::allbinary::business::init::db::LogDbInitInfo', org::allbinary::business::init::db::LogDbInitInfo);

