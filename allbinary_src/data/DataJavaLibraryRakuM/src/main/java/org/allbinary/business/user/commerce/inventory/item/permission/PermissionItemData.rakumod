# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.permission
use v6.d;
need JR;
need java::lang::Object;
my $jci_PermissionItemData;
my $jsf_PermissionItemData__WHO = 'PERMISSIONSITEM_WHO';
my $jsf_PermissionItemData__WHAT = 'PERMISSIONSITEM_WHAT';
my $jsf_PermissionItemData__TYPE = 'PERMISSIONSITEM_TYPE';
my $jsf_PermissionItemData__START_TIME = 'PERMISSIONSITEM_START_TIME';
my $jsf_PermissionItemData__END_TIME = 'PERMISSIONSITEM_END_TIME';
my $jsf_PermissionItemData__REMOTE_ADDR = 'PERMISSIONSITEM_REMOTE_ADDR';

class org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData is java::lang::Object {

    submethod TWEAK() { $jci_PermissionItemData or org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData.jclinit; }

    method jclinit() {
        return if $jci_PermissionItemData;
        $jci_PermissionItemData = True;
    }
    method jsget_WHO() is rw { $jci_PermissionItemData or org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData.jclinit; $jsf_PermissionItemData__WHO }
    method jsget_WHAT() is rw { $jci_PermissionItemData or org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData.jclinit; $jsf_PermissionItemData__WHAT }
    method jsget_TYPE() is rw { $jci_PermissionItemData or org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData.jclinit; $jsf_PermissionItemData__TYPE }
    method jsget_START_TIME() is rw { $jci_PermissionItemData or org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData.jclinit; $jsf_PermissionItemData__START_TIME }
    method jsget_END_TIME() is rw { $jci_PermissionItemData or org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData.jclinit; $jsf_PermissionItemData__END_TIME }
    method jsget_REMOTE_ADDR() is rw { $jci_PermissionItemData or org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData.jclinit; $jsf_PermissionItemData__REMOTE_ADDR }

    method initFields_PermissionItemData() {
        self;
    }

    method jinit_PermissionItemData_0() {
        self.jinit_Object_0();
        self.initFields_PermissionItemData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData);

