# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.billing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::user::address::StreetAddressesEntity;
my $jci_BillingAddressesEntity;

class org::allbinary::data::tables::user::address::billing::BillingAddressesEntity is org::allbinary::data::tables::user::address::StreetAddressesEntity {
    has $.jf_TABLENAME is rw = Any;

    submethod TWEAK() { $jci_BillingAddressesEntity or org::allbinary::data::tables::user::address::billing::BillingAddressesEntity.jclinit; }

    method jclinit() {
        return if $jci_BillingAddressesEntity;
        $jci_BillingAddressesEntity = True;
        org::allbinary::data::tables::user::address::StreetAddressesEntity.jclinit;
    }

    method initFields_BillingAddressesEntity() {
        $!jf_TABLENAME = 'billing';
        self;
    }
    method jinit_BillingAddressesEntity_1($userName is copy) {
        self.jinit_StreetAddressesEntity_1($userName);
        self.initFields_BillingAddressesEntity();
        self.setTableName_1($!jf_TABLENAME);
        self;
    }
}


JR.register('org::allbinary::data::tables::user::address::billing::BillingAddressesEntity', org::allbinary::data::tables::user::address::billing::BillingAddressesEntity);

