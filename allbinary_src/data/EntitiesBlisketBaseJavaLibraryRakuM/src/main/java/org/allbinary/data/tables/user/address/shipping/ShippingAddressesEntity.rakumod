# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::user::address::StreetAddressesEntity;
my $jci_ShippingAddressesEntity;

class org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity is org::allbinary::data::tables::user::address::StreetAddressesEntity {
    has $.jf_TABLENAME is rw = Any;

    submethod TWEAK() { $jci_ShippingAddressesEntity or org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity.jclinit; }

    method jclinit() {
        return if $jci_ShippingAddressesEntity;
        $jci_ShippingAddressesEntity = True;
        org::allbinary::data::tables::user::address::StreetAddressesEntity.jclinit;
    }

    method initFields_ShippingAddressesEntity() {
        $!jf_TABLENAME = 'shipping';
        self;
    }
    method jinit_ShippingAddressesEntity_1($userName is copy) {
        self.jinit_StreetAddressesEntity_1($userName);
        self.initFields_ShippingAddressesEntity();
        self.setTableName_1($!jf_TABLENAME);
        self;
    }
}


JR.register('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity', org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity);

