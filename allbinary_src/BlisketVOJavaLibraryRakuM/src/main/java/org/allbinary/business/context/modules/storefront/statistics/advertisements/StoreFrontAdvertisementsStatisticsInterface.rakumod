# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.advertisements
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_StoreFrontAdvertisementsStatisticsInterface;

role org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsInterface does org::allbinary::data::tables::TableMappingInterface {
}

class org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StoreFrontAdvertisementsStatisticsInterface;
        $jci_StoreFrontAdvertisementsStatisticsInterface = True;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsInterface', org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsInterface);
JR.register('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsInterface_jstatics', org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsInterface_jstatics);

