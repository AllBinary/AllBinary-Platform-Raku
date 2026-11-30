# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.inventory
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface;
my $jci_StoreFrontInventoryStatistics;

class org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatistics is java::lang::Object does org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface {
    has $.jf_totalNumberOfItems is rw = 0;
    has $.jf_totalInventorySaleValueMoney is rw = Any;

    submethod TWEAK() { $jci_StoreFrontInventoryStatistics or org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatistics.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontInventoryStatistics;
        $jci_StoreFrontInventoryStatistics = True;
    }

    method initFields_StoreFrontInventoryStatistics() {
        self;
    }
    method jinit_StoreFrontInventoryStatistics_1($storeFrontInterface is copy) {
        self.jinit_Object_0();
        self.initFields_StoreFrontInventoryStatistics();
        $!jf_totalInventorySaleValueMoney = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
        my $inventoryEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0();
        my $itemVector = $inventoryEntityInterface.getItems_1($storeFrontInterface);
        my $size = $itemVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $itemInterface = $itemVector.get_1($index);
            my $numberInStock = JR.c('java::lang::Integer').valueOf_1($itemInterface.getNumber_0()).intValue_0();
            $!jf_totalNumberOfItems = JR.i64($!jf_totalNumberOfItems + $numberInStock);
            my $itemPriceMoney = $itemInterface.getPrice_0();
            $itemPriceMoney.multiply_1($numberInStock);
            $!jf_totalInventorySaleValueMoney.add_1($itemPriceMoney.toString_0());
        }
        }
        self;
    }
    method getNumber_0() {
        return $!jf_totalNumberOfItems;
    }
    method getTotal_0() {
        return $!jf_totalInventorySaleValueMoney;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData').getInstance_0().jf_NUMBEROFITEMS, self.getNumber_0().toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData').getInstance_0().jf_TOTALVALUE, self.getTotal_0().toString_0());
        return $hashMap;
    }
    method toVector_0() {
        return Any;
    }
    method getKey_0() {
        return Any;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatistics', org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatistics);

