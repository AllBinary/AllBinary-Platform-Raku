# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.option
use v6.d;
need JR;
need java::lang::Object;
my $jci_XmlOptionItemData;
my $jsf_XmlOptionItemData__XML_FILE_STATUS = 'XMLOPTIONITEM_XML_FILE_STATUS';
my $jsf_XmlOptionItemData__OPTION_XML_FILE = 'XMLOPTIONITEM_OPTION_XML_FILE';

class org::allbinary::business::user::commerce::inventory::item::option::XmlOptionItemData is java::lang::Object {

    submethod TWEAK() { $jci_XmlOptionItemData or org::allbinary::business::user::commerce::inventory::item::option::XmlOptionItemData.jclinit; }

    method jclinit() {
        return if $jci_XmlOptionItemData;
        $jci_XmlOptionItemData = True;
    }
    method jsget_XML_FILE_STATUS() is rw { $jci_XmlOptionItemData or org::allbinary::business::user::commerce::inventory::item::option::XmlOptionItemData.jclinit; $jsf_XmlOptionItemData__XML_FILE_STATUS }
    method jsget_OPTION_XML_FILE() is rw { $jci_XmlOptionItemData or org::allbinary::business::user::commerce::inventory::item::option::XmlOptionItemData.jclinit; $jsf_XmlOptionItemData__OPTION_XML_FILE }

    method initFields_XmlOptionItemData() {
        self;
    }

    method jinit_XmlOptionItemData_0() {
        self.jinit_Object_0();
        self.initFields_XmlOptionItemData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::option::XmlOptionItemData', org::allbinary::business::user::commerce::inventory::item::option::XmlOptionItemData);

