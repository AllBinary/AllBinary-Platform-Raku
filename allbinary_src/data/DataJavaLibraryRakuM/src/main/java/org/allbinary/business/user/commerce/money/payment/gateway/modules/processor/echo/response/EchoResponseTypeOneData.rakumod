# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
use v6.d;
need JR;
need java::lang::Object;
my $jci_EchoResponseTypeOneData;
my $jsf_EchoResponseTypeOneData__NAME = 'ECHOTYPE1';

class org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeOneData is java::lang::Object {

    submethod TWEAK() { $jci_EchoResponseTypeOneData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeOneData.jclinit; }

    method jclinit() {
        return if $jci_EchoResponseTypeOneData;
        $jci_EchoResponseTypeOneData = True;
    }
    method jsget_NAME() is rw { $jci_EchoResponseTypeOneData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeOneData.jclinit; $jsf_EchoResponseTypeOneData__NAME }

    method initFields_EchoResponseTypeOneData() {
        self;
    }
    method jinit_EchoResponseTypeOneData_0() {
        self.jinit_Object_0();
        self.initFields_EchoResponseTypeOneData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeOneData', org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::response::EchoResponseTypeOneData);

