# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentTransactionInterfaceFactoryInterface;

role org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactoryInterface {
}

class org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PaymentTransactionInterfaceFactoryInterface;
        $jci_PaymentTransactionInterfaceFactoryInterface = True;
    }
    
    
    
    
    
    
    
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactoryInterface', org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactoryInterface);
JR.register('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactoryInterface_jstatics', org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactoryInterface_jstatics);
#jdeclare: getInstance_1 getSaleTransaction_1 getCreditTransaction_1 getAuthorizationTransaction_1 getCaptureDelayedTransaction_1 getVoidTransaction_1 getInquiryTransaction_1

