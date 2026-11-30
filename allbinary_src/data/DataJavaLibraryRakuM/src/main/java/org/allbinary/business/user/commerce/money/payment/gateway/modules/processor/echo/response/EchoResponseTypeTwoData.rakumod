# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
use v6.d;
need JR;
need java::lang::Object;
my $jci_EchoResponseTypeTwoData;
my $jsf_EchoResponseTypeTwoData__NAME = 'ECHOTYPE2';

class org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeTwoData is java::lang::Object {

    submethod TWEAK() { $jci_EchoResponseTypeTwoData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeTwoData.jclinit; }

    method jclinit() {
        return if $jci_EchoResponseTypeTwoData;
        $jci_EchoResponseTypeTwoData = True;
    }
    method jsget_NAME() is rw { $jci_EchoResponseTypeTwoData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeTwoData.jclinit; $jsf_EchoResponseTypeTwoData__NAME }

    method initFields_EchoResponseTypeTwoData() {
        self;
    }
    method jinit_EchoResponseTypeTwoData_0() {
        self.jinit_Object_0();
        self.initFields_EchoResponseTypeTwoData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeTwoData', org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeTwoData);

