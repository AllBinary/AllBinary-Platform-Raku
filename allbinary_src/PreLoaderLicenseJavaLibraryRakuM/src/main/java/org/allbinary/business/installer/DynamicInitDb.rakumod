# Generated Code Do Not Modify
# package org.allbinary.business.installer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::installer::InitDb;
my $jci_DynamicInitDb;

class org::allbinary::business::installer::DynamicInitDb is org::allbinary::business::installer::InitDb {

    submethod TWEAK() { $jci_DynamicInitDb or org::allbinary::business::installer::DynamicInitDb.jclinit; }

    method jclinit() {
        return if $jci_DynamicInitDb;
        $jci_DynamicInitDb = True;
        org::allbinary::business::installer::InitDb.jclinit;
    }

    method initFields_DynamicInitDb() {
        self;
    }
    method jinit_DynamicInitDb_1($abeClientInformation is copy) {
        self.jinit_InitDb_0();
        self.initFields_DynamicInitDb();
        self.setHelper_1(JR.c('org::allbinary::business::init::db::InitDbHelperFactory').getInstance_1($abeClientInformation));
        self;
    }
    method jinit_DynamicInitDb_2($abeClientInformation is copy, $databaseConnectionInfoInterface is copy) {
        self.jinit_InitDb_0();
        self.initFields_DynamicInitDb();
        self.setHelper_1(JR.c('org::allbinary::business::init::db::InitDbHelperFactory').getInstance_2($abeClientInformation, $databaseConnectionInfoInterface));
        self;
    }
}


JR.register('org::allbinary::business::installer::DynamicInitDb', org::allbinary::business::installer::DynamicInitDb);

