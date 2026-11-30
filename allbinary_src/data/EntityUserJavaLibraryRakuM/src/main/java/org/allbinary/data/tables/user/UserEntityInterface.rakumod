# Generated Code Do Not Modify
# package org.allbinary.data.tables.user
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_UserEntityInterface;

role org::allbinary::data::tables::user::UserEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::user::UserEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UserEntityInterface;
        $jci_UserEntityInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::data::tables::user::UserEntityInterface', org::allbinary::data::tables::user::UserEntityInterface);
JR.register('org::allbinary::data::tables::user::UserEntityInterface_jstatics', org::allbinary::data::tables::user::UserEntityInterface_jstatics);
#jdeclare: getAdministrators_0 getStoreManagers_1 getCustomers_0 getUsersWithRole_1 getUsers_1 getUser_1 login_2 deleteWhere_2 insert_1 update_2

