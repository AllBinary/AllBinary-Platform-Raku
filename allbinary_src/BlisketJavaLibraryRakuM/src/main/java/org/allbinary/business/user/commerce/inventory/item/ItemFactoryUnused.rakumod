# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ItemFactoryUnused;

class org::allbinary::business::user::commerce::inventory::item::ItemFactoryUnused is java::lang::Object {

    submethod TWEAK() { $jci_ItemFactoryUnused or org::allbinary::business::user::commerce::inventory::item::ItemFactoryUnused.jclinit; }

    method jclinit() {
        return if $jci_ItemFactoryUnused;
        $jci_ItemFactoryUnused = True;
    }

    method initFields_ItemFactoryUnused() {
        self;
    }
    method jinit_ItemFactoryUnused_0() {
        self.jinit_Object_0();
        self.initFields_ItemFactoryUnused();
        self;
    }
    multi method getInstance_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        $jci_ItemFactoryUnused or org::allbinary::business::user::commerce::inventory::item::ItemFactoryUnused.jclinit;
        return JR.c('org::allbinary::business::user::commerce::inventory::item::Item').new.jinit_Item_1($hashMap);
    }
    multi method getInstance_1($request is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        $jci_ItemFactoryUnused or org::allbinary::business::user::commerce::inventory::item::ItemFactoryUnused.jclinit;
        return JR.c('org::allbinary::business::user::commerce::inventory::item::Item').new.jinit_Item_1(JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($request).toHashMap_0());
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::ItemFactoryUnused', org::allbinary::business::user::commerce::inventory::item::ItemFactoryUnused);

