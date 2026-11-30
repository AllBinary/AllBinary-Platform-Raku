# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_StreetAddressesEntityInterface;

role org::allbinary::data::tables::user::address::StreetAddressesEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::user::address::StreetAddressesEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StreetAddressesEntityInterface;
        $jci_StreetAddressesEntityInterface = True;
    }
    
    
    
    
    
    
}


JR.register('org::allbinary::data::tables::user::address::StreetAddressesEntityInterface', org::allbinary::data::tables::user::address::StreetAddressesEntityInterface);
JR.register('org::allbinary::data::tables::user::address::StreetAddressesEntityInterface_jstatics', org::allbinary::data::tables::user::address::StreetAddressesEntityInterface_jstatics);
#jdeclare: remove_1 add_1 update_1 getLastId_0 getDefault_0 setDefault_1

