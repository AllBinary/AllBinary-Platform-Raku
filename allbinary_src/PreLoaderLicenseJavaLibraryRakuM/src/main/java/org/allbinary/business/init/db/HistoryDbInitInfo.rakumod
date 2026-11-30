# Generated Code Do Not Modify
# package org.allbinary.business.init.db
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::init::db::DbInitInfo;
my $jci_HistoryDbInitInfo;
my $jsf_HistoryDbInitInfo__INITFILE = 'historydbinitdata.dat';

class org::allbinary::business::init::db::HistoryDbInitInfo is org::allbinary::business::init::db::DbInitInfo {

    submethod TWEAK() { $jci_HistoryDbInitInfo or org::allbinary::business::init::db::HistoryDbInitInfo.jclinit; }

    method jclinit() {
        return if $jci_HistoryDbInitInfo;
        $jci_HistoryDbInitInfo = True;
        org::allbinary::business::init::db::DbInitInfo.jclinit;
    }
    method jsget_INITFILE() is rw { $jci_HistoryDbInitInfo or org::allbinary::business::init::db::HistoryDbInitInfo.jclinit; $jsf_HistoryDbInitInfo__INITFILE }

    method initFields_HistoryDbInitInfo() {
        self;
    }
    method jinit_HistoryDbInitInfo_0() {
        self.jinit_DbInitInfo_2($jsf_HistoryDbInitInfo__INITFILE, True);
        self.initFields_HistoryDbInitInfo();
        self;
    }
    method jinit_HistoryDbInitInfo_1($read is copy) {
        self.jinit_DbInitInfo_2($jsf_HistoryDbInitInfo__INITFILE, $read);
        self.initFields_HistoryDbInitInfo();
        self;
    }
}


JR.register('org::allbinary::business::init::db::HistoryDbInitInfo', org::allbinary::business::init::db::HistoryDbInitInfo);

