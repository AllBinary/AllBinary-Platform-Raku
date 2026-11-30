# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentGatewayData;
my $jsf_PaymentGatewayData__CRYPTNUM = 5;
my $jsf_PaymentGatewayData__ID = Any;
my $jsf_PaymentGatewayData__NAME = Any;
my $jsf_PaymentGatewayData__VALUE = Any;
my $jsf_PaymentGatewayData__PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE = Any;
my $jsf_PaymentGatewayData__PAYMENTPROCESSORINTERFACEFACTORYINTERFACE = Any;
my $jsf_PaymentGatewayData__MODE = Any;
my $jsf_PaymentGatewayData__SERVERPROTOCOL = Any;
my $jsf_PaymentGatewayData__SERVER = Any;
my $jsf_PaymentGatewayData__SERVERPORT = Any;
my $jsf_PaymentGatewayData__SERVERPATH = Any;
my $jsf_PaymentGatewayData__TESTPROTOCOL = Any;
my $jsf_PaymentGatewayData__TESTSERVER = Any;
my $jsf_PaymentGatewayData__TESTPORT = Any;
my $jsf_PaymentGatewayData__TESTPATH = Any;
my $jsf_PaymentGatewayData__TIMEOUT = Any;
my $jsf_PaymentGatewayData__PROXYPROTOCOL = Any;
my $jsf_PaymentGatewayData__PROXYSERVER = Any;
my $jsf_PaymentGatewayData__PROXYPATH = Any;
my $jsf_PaymentGatewayData__PROXYUSERNAME = Any;
my $jsf_PaymentGatewayData__PROXYPASSWORD = Any;
my $jsf_PaymentGatewayData__PROXYPORT = Any;
my $jsf_PaymentGatewayData__PROXYTIMEOUT = Any;
my $jsf_PaymentGatewayData__SPECIAL1 = Any;
my $jsf_PaymentGatewayData__SPECIAL2 = Any;
my $jsf_PaymentGatewayData__SPECIAL3 = Any;
my $jsf_PaymentGatewayData__SPECIAL4 = Any;
my $jsf_PaymentGatewayData__SPECIAL5 = Any;
my $jsf_PaymentGatewayData__SPECIAL6 = Any;
my $jsf_PaymentGatewayData__SPECIAL7 = Any;
my $jsf_PaymentGatewayData__SPECIAL8 = Any;
my $jsf_PaymentGatewayData__SPECIAL9 = Any;

class org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData is java::lang::Object {
    has $.jf_key is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayData;
        $jci_PaymentGatewayData = True;
        $jsf_PaymentGatewayData__ID = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PAYMENTGATEWAY_ID');
        $jsf_PaymentGatewayData__NAME = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PAYMENTGATEWAY_NAME');
        $jsf_PaymentGatewayData__VALUE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PAYMENTGATEWAY_VALUE');
        $jsf_PaymentGatewayData__PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE');
        $jsf_PaymentGatewayData__PAYMENTPROCESSORINTERFACEFACTORYINTERFACE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE');
        $jsf_PaymentGatewayData__MODE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('MODE');
        $jsf_PaymentGatewayData__SERVERPROTOCOL = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SERVERPROTOCOL');
        $jsf_PaymentGatewayData__SERVER = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SERVER');
        $jsf_PaymentGatewayData__SERVERPORT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SERVERPORT');
        $jsf_PaymentGatewayData__SERVERPATH = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SERVERPATH');
        $jsf_PaymentGatewayData__TESTPROTOCOL = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('TESTSERVERPROTOCOL');
        $jsf_PaymentGatewayData__TESTSERVER = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('TESTSERVER');
        $jsf_PaymentGatewayData__TESTPORT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('TESTPORT');
        $jsf_PaymentGatewayData__TESTPATH = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('TESTSERVERPATH');
        $jsf_PaymentGatewayData__TIMEOUT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('TIMEOUT');
        $jsf_PaymentGatewayData__PROXYPROTOCOL = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PROXYPROTOCOL');
        $jsf_PaymentGatewayData__PROXYSERVER = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PROXYSERVER');
        $jsf_PaymentGatewayData__PROXYPATH = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PROXYPATH');
        $jsf_PaymentGatewayData__PROXYUSERNAME = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PROXYUSERNAME');
        $jsf_PaymentGatewayData__PROXYPASSWORD = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PROXYPASSWORD');
        $jsf_PaymentGatewayData__PROXYPORT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PROXYPORT');
        $jsf_PaymentGatewayData__PROXYTIMEOUT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('PROXYTIMEOUT');
        $jsf_PaymentGatewayData__SPECIAL1 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SPECIAL1');
        $jsf_PaymentGatewayData__SPECIAL2 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SPECIAL2');
        $jsf_PaymentGatewayData__SPECIAL3 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SPECIAL3');
        $jsf_PaymentGatewayData__SPECIAL4 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SPECIAL4');
        $jsf_PaymentGatewayData__SPECIAL5 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SPECIAL5');
        $jsf_PaymentGatewayData__SPECIAL6 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SPECIAL6');
        $jsf_PaymentGatewayData__SPECIAL7 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SPECIAL7');
        $jsf_PaymentGatewayData__SPECIAL8 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SPECIAL8');
        $jsf_PaymentGatewayData__SPECIAL9 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').new.jinit_PaymentGatewayData_1('SPECIAL9');
    }
    method jsget_CRYPTNUM() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__CRYPTNUM }
    method jsget_ID() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__ID }
    method jsget_NAME() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__NAME }
    method jsget_VALUE() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__VALUE }
    method jsget_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE }
    method jsget_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__PAYMENTPROCESSORINTERFACEFACTORYINTERFACE }
    method jsget_MODE() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__MODE }
    method jsget_SERVERPROTOCOL() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SERVERPROTOCOL }
    method jsget_SERVER() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SERVER }
    method jsget_SERVERPORT() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SERVERPORT }
    method jsget_SERVERPATH() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SERVERPATH }
    method jsget_TESTPROTOCOL() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__TESTPROTOCOL }
    method jsget_TESTSERVER() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__TESTSERVER }
    method jsget_TESTPORT() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__TESTPORT }
    method jsget_TESTPATH() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__TESTPATH }
    method jsget_TIMEOUT() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__TIMEOUT }
    method jsget_PROXYPROTOCOL() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__PROXYPROTOCOL }
    method jsget_PROXYSERVER() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__PROXYSERVER }
    method jsget_PROXYPATH() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__PROXYPATH }
    method jsget_PROXYUSERNAME() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__PROXYUSERNAME }
    method jsget_PROXYPASSWORD() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__PROXYPASSWORD }
    method jsget_PROXYPORT() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__PROXYPORT }
    method jsget_PROXYTIMEOUT() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__PROXYTIMEOUT }
    method jsget_SPECIAL1() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SPECIAL1 }
    method jsget_SPECIAL2() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SPECIAL2 }
    method jsget_SPECIAL3() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SPECIAL3 }
    method jsget_SPECIAL4() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SPECIAL4 }
    method jsget_SPECIAL5() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SPECIAL5 }
    method jsget_SPECIAL6() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SPECIAL6 }
    method jsget_SPECIAL7() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SPECIAL7 }
    method jsget_SPECIAL8() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SPECIAL8 }
    method jsget_SPECIAL9() is rw { $jci_PaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData.jclinit; $jsf_PaymentGatewayData__SPECIAL9 }

    method initFields_PaymentGatewayData() {
        self;
    }
    method jinit_PaymentGatewayData_1($value is copy) {
        self.jinit_Object_0();
        self.initFields_PaymentGatewayData();
        $!jf_key = $value;
        self;
    }
    method toString_0() {
        return $!jf_key;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData);

