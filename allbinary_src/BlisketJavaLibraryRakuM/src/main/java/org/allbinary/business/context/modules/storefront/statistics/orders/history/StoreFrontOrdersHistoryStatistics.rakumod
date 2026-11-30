# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders.history
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface;
my $jci_StoreFrontOrdersHistoryStatistics;

class org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatistics is java::lang::Object does org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface {
    has $.jf_numberOfOrdersLong is rw = Any;
    has $.jf_subTotalMoney is rw = Any;
    has $.jf_shippingCostMoney is rw = Any;
    has $.jf_taxesMoney is rw = Any;
    has $.jf_totalMoney is rw = Any;

    submethod TWEAK() { $jci_StoreFrontOrdersHistoryStatistics or org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatistics.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontOrdersHistoryStatistics;
        $jci_StoreFrontOrdersHistoryStatistics = True;
    }

    method initFields_StoreFrontOrdersHistoryStatistics() {
        self;
    }
    method jinit_StoreFrontOrdersHistoryStatistics_1($storeFrontInterface is copy) {
        self.jinit_Object_0();
        self.initFields_StoreFrontOrdersHistoryStatistics();
        $!jf_subTotalMoney = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
        $!jf_shippingCostMoney = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
        $!jf_taxesMoney = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
        $!jf_totalMoney = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
        my $orderHistoryEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0();
        my $orderHistoryInterfaceVector = $orderHistoryEntityInterface.getStoreOrders_1($storeFrontInterface);
        my $numberOfOrders = 0;
        my $orderHistoryInterface = Any;
        my $size = $orderHistoryInterfaceVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $orderHistoryInterface = $orderHistoryInterfaceVector.get_1($index);
            $numberOfOrders = JR.i64($numberOfOrders + 1);
            $!jf_subTotalMoney.add_1($orderHistoryInterface.getSubTotal_0());
            $!jf_shippingCostMoney.add_1($orderHistoryInterface.getShippingCost_0());
            $!jf_taxesMoney.add_1($orderHistoryInterface.getTaxes_0());
            $!jf_totalMoney.add_1($orderHistoryInterface.getTotal_0());
        }
        }
        $!jf_numberOfOrdersLong = $numberOfOrders;
        self;
    }
    method getNumberOfOrders_0() {
        return $!jf_numberOfOrdersLong;
    }
    method getSubTotal_0() {
        return $!jf_subTotalMoney;
    }
    method getShippingCost_0() {
        return $!jf_shippingCostMoney;
    }
    method getTaxes_0() {
        return $!jf_taxesMoney;
    }
    method getTotal_0() {
        return $!jf_totalMoney;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $storeFrontOrdersHistoryStatisticsData = JR.c('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData').getInstance_0();
        $hashMap.put_2($storeFrontOrdersHistoryStatisticsData.jf_NUMBEROFORDERS, self.getNumberOfOrders_0().toString_0());
        $hashMap.put_2($storeFrontOrdersHistoryStatisticsData.jf_SUBTOTAL, self.getSubTotal_0().toString_0());
        $hashMap.put_2($storeFrontOrdersHistoryStatisticsData.jf_SHIPPINGCOST, self.getShippingCost_0().toString_0());
        $hashMap.put_2($storeFrontOrdersHistoryStatisticsData.jf_TAXES, self.getTaxes_0().toString_0());
        $hashMap.put_2($storeFrontOrdersHistoryStatisticsData.jf_TOTAL, self.getTotal_0().toString_0());
        return $hashMap;
    }
    method toVector_0() {
        return Any;
    }
    method getKey_0() {
        return Any;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatistics', org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatistics);

