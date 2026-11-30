# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_AdvertisementsEntityInterface;

role org::allbinary::data::tables::advertisement::AdvertisementsEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::advertisement::AdvertisementsEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AdvertisementsEntityInterface;
        $jci_AdvertisementsEntityInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::data::tables::advertisement::AdvertisementsEntityInterface', org::allbinary::data::tables::advertisement::AdvertisementsEntityInterface);
JR.register('org::allbinary::data::tables::advertisement::AdvertisementsEntityInterface_jstatics', org::allbinary::data::tables::advertisement::AdvertisementsEntityInterface_jstatics);
#jdeclare: delete_1 insert_1 update_1

