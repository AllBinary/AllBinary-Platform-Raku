# Generated Code Do Not Modify
# package org.allbinary.business.init.db
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitDbHelperFactory;
my $jsf_InitDbHelperFactory__CLASSNAME = 'org.allbinary.business.installer.InitDbCrypted';

class org::allbinary::business::init::db::InitDbHelperFactory is java::lang::Object {

    submethod TWEAK() { $jci_InitDbHelperFactory or org::allbinary::business::init::db::InitDbHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_InitDbHelperFactory;
        $jci_InitDbHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_InitDbHelperFactory or org::allbinary::business::init::db::InitDbHelperFactory.jclinit; $jsf_InitDbHelperFactory__CLASSNAME }

    method initFields_InitDbHelperFactory() {
        self;
    }
    method jinit_InitDbHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_InitDbHelperFactory();
        self;
    }
    method getInstance_2($abeClientInformation is copy, $databaseConnectionInfoInterface is copy) {
        $jci_InitDbHelperFactory or org::allbinary::business::init::db::InitDbHelperFactory.jclinit;
        my $params = JR.newArray(1, Any);
        my $classes = JR.newArray(1, Any);
        $classes[0] = JR.classOf('org::allbinary::business::init::db::DatabaseConnectionInfoInterface');
        $params[0] = $databaseConnectionInfoInterface;
        my $anyType = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_4($abeClientInformation, $jsf_InitDbHelperFactory__CLASSNAME, $classes, $params);
        return $anyType;
    }
    method getInstance_1($abeClientInformation is copy) {
        $jci_InitDbHelperFactory or org::allbinary::business::init::db::InitDbHelperFactory.jclinit;
        my $anyType = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_4($abeClientInformation, $jsf_InitDbHelperFactory__CLASSNAME, Any, Any);
        return $anyType;
    }
}


JR.register('org::allbinary::business::init::db::InitDbHelperFactory', org::allbinary::business::init::db::InitDbHelperFactory);

