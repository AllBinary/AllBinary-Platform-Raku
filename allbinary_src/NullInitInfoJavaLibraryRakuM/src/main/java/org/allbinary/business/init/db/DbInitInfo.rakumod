# Generated Code Do Not Modify
# package org.allbinary.business.init.db
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::init::db::DbConnectionInfo;
my $jci_DbInitInfo;

class org::allbinary::business::init::db::DbInitInfo is org::allbinary::business::init::db::DbConnectionInfo {

    submethod TWEAK() { $jci_DbInitInfo or org::allbinary::business::init::db::DbInitInfo.jclinit; }

    method jclinit() {
        return if $jci_DbInitInfo;
        $jci_DbInitInfo = True;
        org::allbinary::business::init::db::DbConnectionInfo.jclinit;
    }

    method initFields_DbInitInfo() {
        self;
    }
    method jinit_DbInitInfo_2($initFileName is copy, $read is copy) {
        self.jinit_DbConnectionInfo_0();
        self.initFields_DbInitInfo();
        self;
    }
    method getUrl_0() {
        my $url = self.org::allbinary::business::init::db::DbConnectionInfo::getUrl_0();
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Url: ') ~ JR.s($url)), self, 'getUrl');
        return $url;
    }
    method write_0() {
    }
    method load_0() {
    }
    method setHasRead_1($value is copy) {
    }
}


JR.register('org::allbinary::business::init::db::DbInitInfo', org::allbinary::business::init::db::DbInitInfo);

