# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_CustomItemUtil;
my $jsf_CustomItemUtil__instance = Any;

class org::allbinary::graphics::form::item::CustomItemUtil is java::lang::Object {
    has $.jf_CUSTOM_ITEM_ARRAY is rw = Any;

    submethod TWEAK() { $jci_CustomItemUtil or org::allbinary::graphics::form::item::CustomItemUtil.jclinit; }

    method jclinit() {
        return if $jci_CustomItemUtil;
        $jci_CustomItemUtil = True;
        $jsf_CustomItemUtil__instance = JR.c('org::allbinary::graphics::form::item::CustomItemUtil').new.jinit_CustomItemUtil_0();
    }
    method jsget_instance() is rw { $jci_CustomItemUtil or org::allbinary::graphics::form::item::CustomItemUtil.jclinit; $jsf_CustomItemUtil__instance }

    method initFields_CustomItemUtil() {
        $!jf_CUSTOM_ITEM_ARRAY = JR.newArray(0, Any);
        self;
    }

    method jinit_CustomItemUtil_0() {
        self.jinit_Object_0();
        self.initFields_CustomItemUtil();
        self;
    }
    method getInstance_0() {
        $jci_CustomItemUtil or org::allbinary::graphics::form::item::CustomItemUtil.jclinit;
        return $jsf_CustomItemUtil__instance;
    }
}


JR.register('org::allbinary::graphics::form::item::CustomItemUtil', org::allbinary::graphics::form::item::CustomItemUtil);

