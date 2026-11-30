# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ABCustomItemStateListener;

role org::allbinary::graphics::form::item::ABCustomItemStateListener {
}

class org::allbinary::graphics::form::item::ABCustomItemStateListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ABCustomItemStateListener;
        $jci_ABCustomItemStateListener = True;
    }
}


JR.register('org::allbinary::graphics::form::item::ABCustomItemStateListener', org::allbinary::graphics::form::item::ABCustomItemStateListener);
JR.register('org::allbinary::graphics::form::item::ABCustomItemStateListener_jstatics', org::allbinary::graphics::form::item::ABCustomItemStateListener_jstatics);

