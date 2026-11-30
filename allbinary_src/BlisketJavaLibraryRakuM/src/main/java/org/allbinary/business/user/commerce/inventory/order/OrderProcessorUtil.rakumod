# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderProcessorUtil;
my $jsf_OrderProcessorUtil__instance = Any;

class org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil is java::lang::Object {
    has $.jf_ORDER_PROCESSED is rw = Any;

    submethod TWEAK() { $jci_OrderProcessorUtil or org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil.jclinit; }

    method jclinit() {
        return if $jci_OrderProcessorUtil;
        $jci_OrderProcessorUtil = True;
        $jsf_OrderProcessorUtil__instance = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil').new.jinit_OrderProcessorUtil_0();
    }
    method jsget_instance() is rw { $jci_OrderProcessorUtil or org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil.jclinit; $jsf_OrderProcessorUtil__instance }

    method initFields_OrderProcessorUtil() {
        $!jf_ORDER_PROCESSED = 'Order Processed';
        self;
    }

    method jinit_OrderProcessorUtil_0() {
        self.jinit_Object_0();
        self.initFields_OrderProcessorUtil();
        self;
    }
    method getInstance_0() {
        $jci_OrderProcessorUtil or org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil.jclinit;
        return $jsf_OrderProcessorUtil__instance;
    }
    method process_2($userName is copy, $order is copy) {
        my $orderItems = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity').new.jinit_OrderItemsEntity_0();
        my $orderHistory = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity').new.jinit_OrderHistoryEntity_0();
        $order.setId_1(JR.c('org::allbinary::data::generator::OrderIdGenerator').new.jinit_OrderIdGenerator_0().getNext_0());
        $orderItems.insert_2($userName, $order);
        $orderHistory.insert_2($userName, $order);
        return $!jf_ORDER_PROCESSED;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil', org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil);

