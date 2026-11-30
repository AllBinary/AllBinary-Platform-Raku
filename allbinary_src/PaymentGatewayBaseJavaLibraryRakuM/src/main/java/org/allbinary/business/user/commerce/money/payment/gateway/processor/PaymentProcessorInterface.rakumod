# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.processor
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_PaymentProcessorInterface;

role org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterface does org::allbinary::data::tree::dom::DomNodeInterface {
}

class org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PaymentProcessorInterface;
        $jci_PaymentProcessorInterface = True;
    }
    
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterface', org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterface);
JR.register('org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterface_jstatics', org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterface_jstatics);
#jdeclare: process_0

