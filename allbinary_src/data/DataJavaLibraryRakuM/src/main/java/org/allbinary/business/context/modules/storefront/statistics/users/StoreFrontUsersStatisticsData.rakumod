# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.users
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontUsersStatisticsData;
my $jsf_StoreFrontUsersStatisticsData__instance = Any;

class org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_NUMBEROFUSERS is rw = Any;

    submethod TWEAK() { $jci_StoreFrontUsersStatisticsData or org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontUsersStatisticsData;
        $jci_StoreFrontUsersStatisticsData = True;
        $jsf_StoreFrontUsersStatisticsData__instance = JR.c('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData').new.jinit_StoreFrontUsersStatisticsData_0();
    }
    method jsget_instance() is rw { $jci_StoreFrontUsersStatisticsData or org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData.jclinit; $jsf_StoreFrontUsersStatisticsData__instance }

    method initFields_StoreFrontUsersStatisticsData() {
        $!jf_NAME = 'STOREFRONT_USERS_STATISTICS_NAME';
        $!jf_NUMBEROFUSERS = 'STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS';
        self;
    }
    method jinit_StoreFrontUsersStatisticsData_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontUsersStatisticsData();
        self;
    }
    method getInstance_0() {
        $jci_StoreFrontUsersStatisticsData or org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData.jclinit;
        return $jsf_StoreFrontUsersStatisticsData__instance;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData', org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData);

