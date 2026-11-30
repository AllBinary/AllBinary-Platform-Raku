# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_ItemIndexDx;
my $jsf_ItemIndexDx__instance = Any;

class org::allbinary::graphics::form::ItemIndexDx is java::lang::Object {

    submethod TWEAK() { $jci_ItemIndexDx or org::allbinary::graphics::form::ItemIndexDx.jclinit; }

    method jclinit() {
        return if $jci_ItemIndexDx;
        $jci_ItemIndexDx = True;
        $jsf_ItemIndexDx__instance = JR.c('org::allbinary::graphics::form::ItemIndexDx').new.jinit_ItemIndexDx_0();
    }
    method jsget_instance() is rw { $jci_ItemIndexDx or org::allbinary::graphics::form::ItemIndexDx.jclinit; $jsf_ItemIndexDx__instance }

    method initFields_ItemIndexDx() {
        self;
    }

    method jinit_ItemIndexDx_0() {
        self.jinit_Object_0();
        self.initFields_ItemIndexDx();
        self;
    }
    method getInstance_0() {
        $jci_ItemIndexDx or org::allbinary::graphics::form::ItemIndexDx.jclinit;
        return $jsf_ItemIndexDx__instance;
    }
    method getDx_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return 0;
    }
}


JR.register('org::allbinary::graphics::form::ItemIndexDx', org::allbinary::graphics::form::ItemIndexDx);

