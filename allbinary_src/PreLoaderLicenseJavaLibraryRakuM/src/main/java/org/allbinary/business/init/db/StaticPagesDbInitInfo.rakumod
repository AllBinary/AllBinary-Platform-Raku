# Generated Code Do Not Modify
# package org.allbinary.business.init.db
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::init::db::DbInitInfo;
my $jci_StaticPagesDbInitInfo;
my $jsf_StaticPagesDbInitInfo__INITFILE = 'staticpagesbinitdata.dat';

class org::allbinary::business::init::db::StaticPagesDbInitInfo is org::allbinary::business::init::db::DbInitInfo {

    submethod TWEAK() { $jci_StaticPagesDbInitInfo or org::allbinary::business::init::db::StaticPagesDbInitInfo.jclinit; }

    method jclinit() {
        return if $jci_StaticPagesDbInitInfo;
        $jci_StaticPagesDbInitInfo = True;
        org::allbinary::business::init::db::DbInitInfo.jclinit;
    }
    method jsget_INITFILE() is rw { $jci_StaticPagesDbInitInfo or org::allbinary::business::init::db::StaticPagesDbInitInfo.jclinit; $jsf_StaticPagesDbInitInfo__INITFILE }

    method initFields_StaticPagesDbInitInfo() {
        self;
    }
    method jinit_StaticPagesDbInitInfo_0() {
        self.jinit_DbInitInfo_2($jsf_StaticPagesDbInitInfo__INITFILE, True);
        self.initFields_StaticPagesDbInitInfo();
        self;
    }
    method jinit_StaticPagesDbInitInfo_1($read is copy) {
        self.jinit_DbInitInfo_2($jsf_StaticPagesDbInitInfo__INITFILE, $read);
        self.initFields_StaticPagesDbInitInfo();
        self;
    }
}


JR.register('org::allbinary::business::init::db::StaticPagesDbInitInfo', org::allbinary::business::init::db::StaticPagesDbInitInfo);

