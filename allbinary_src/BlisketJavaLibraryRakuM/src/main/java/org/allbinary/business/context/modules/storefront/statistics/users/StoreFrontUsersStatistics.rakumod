# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.users
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface;
my $jci_StoreFrontUsersStatistics;

class org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatistics is java::lang::Object does org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface {
    has $.jf_totalNumberOfUsers is rw = Any;
    has $.jf_totalUsersByRoleHashMap is rw = Any;

    submethod TWEAK() { $jci_StoreFrontUsersStatistics or org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatistics.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontUsersStatistics;
        $jci_StoreFrontUsersStatistics = True;
    }

    method initFields_StoreFrontUsersStatistics() {
        self;
    }
    method jinit_StoreFrontUsersStatistics_1($storeFrontInterface is copy) {
        self.jinit_Object_0();
        self.initFields_StoreFrontUsersStatistics();
        $!jf_totalUsersByRoleHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $userEntityInterface = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0();
        my $userVector = $userEntityInterface.getCustomers_0();
        $!jf_totalNumberOfUsers = $userVector.size_0();
        my $size = $userVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $userInterface = $userVector.get_1($index);
            my $nextUserRole = $userInterface.getRole_0();
            my $currentNumberOfUsersForRole = self.getNewTotal_1($nextUserRole);
            $!jf_totalUsersByRoleHashMap.put_2($nextUserRole, $currentNumberOfUsersForRole);
        }
        }
        self;
    }
    method getNewTotal_1($userRole is copy) {
        my $numberOfUsersForRoleLong = $!jf_totalUsersByRoleHashMap.get_1($userRole);
        if ((!($numberOfUsersForRoleLong).defined)) {
            $numberOfUsersForRoleLong = 0;
        }
        return JR.i64($numberOfUsersForRoleLong.longValue_0() + 1);
    }
    method getNumberOfUsers_0() {
        return $!jf_totalNumberOfUsers;
    }
    method getNumberOfUsersByRole_1($role is copy) {
        my $totalForRole = $!jf_totalUsersByRoleHashMap.get_1($role);
        return $totalForRole;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData').getInstance_0().jf_NUMBEROFUSERS, self.getNumberOfUsers_0().toString_0());
        my $setOfUserRoles = $!jf_totalUsersByRoleHashMap.keySet_0();
        my $nextUserRole = Any;
        my $userRoleArray = $setOfUserRoles.toArray_0();
        my $size = $userRoleArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextUserRole = $userRoleArray[$index];
            my $totalForRole = $!jf_totalUsersByRoleHashMap.get_1($nextUserRole);
            $hashMap.put_2($nextUserRole.toString_0(), $totalForRole.toString_0());
        }
        }
        return $hashMap;
    }
    method toVector_0() {
        return Any;
    }
    method getKey_0() {
        return Any;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatistics', org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatistics);

