# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.users
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_StoreFrontUsersStatisticsInterface;

role org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface does org::allbinary::data::tables::TableMappingInterface {
}

class org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StoreFrontUsersStatisticsInterface;
        $jci_StoreFrontUsersStatisticsInterface = True;
    }
    
    
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface', org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface);
JR.register('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface_jstatics', org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface_jstatics);
#jdeclare: getNumberOfUsers_0 getNumberOfUsersByRole_1

