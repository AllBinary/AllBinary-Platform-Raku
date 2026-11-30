# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
use v6.d;
need JR;
need java::lang::Object;
my $jci_EchoResponseTypeThreeData;
my $jsf_EchoResponseTypeThreeData__NAME = 'ECHOTYPE3';

class org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeThreeData is java::lang::Object {

    submethod TWEAK() { $jci_EchoResponseTypeThreeData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeThreeData.jclinit; }

    method jclinit() {
        return if $jci_EchoResponseTypeThreeData;
        $jci_EchoResponseTypeThreeData = True;
    }
    method jsget_NAME() is rw { $jci_EchoResponseTypeThreeData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeThreeData.jclinit; $jsf_EchoResponseTypeThreeData__NAME }

    method initFields_EchoResponseTypeThreeData() {
        self;
    }
    method jinit_EchoResponseTypeThreeData_0() {
        self.jinit_Object_0();
        self.initFields_EchoResponseTypeThreeData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeThreeData', org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeThreeData);

