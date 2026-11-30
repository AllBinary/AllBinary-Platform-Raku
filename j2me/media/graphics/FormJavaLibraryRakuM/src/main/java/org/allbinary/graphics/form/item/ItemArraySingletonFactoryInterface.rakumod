# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ItemArraySingletonFactoryInterface;

role org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface {
}

class org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ItemArraySingletonFactoryInterface;
        $jci_ItemArraySingletonFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface', org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface);
JR.register('org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface_jstatics', org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface_jstatics);
#jdeclare: getItems_0

