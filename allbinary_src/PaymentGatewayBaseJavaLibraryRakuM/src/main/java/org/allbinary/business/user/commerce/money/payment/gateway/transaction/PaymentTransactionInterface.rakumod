# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_PaymentTransactionInterface;

role org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterface does org::allbinary::data::tables::TableMappingInterface does org::allbinary::data::tree::dom::DomNodeInterface {
}

class org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PaymentTransactionInterface;
        $jci_PaymentTransactionInterface = True;
    }
    
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterface', org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterface);
JR.register('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterface_jstatics', org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterface_jstatics);
#jdeclare: getOrderHistory_0

