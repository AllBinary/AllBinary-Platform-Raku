# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ABCustomItemCommandListener;

role org::allbinary::graphics::form::item::ABCustomItemCommandListener {
}

class org::allbinary::graphics::form::item::ABCustomItemCommandListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ABCustomItemCommandListener;
        $jci_ABCustomItemCommandListener = True;
    }
}


JR.register('org::allbinary::graphics::form::item::ABCustomItemCommandListener', org::allbinary::graphics::form::item::ABCustomItemCommandListener);
JR.register('org::allbinary::graphics::form::item::ABCustomItemCommandListener_jstatics', org::allbinary::graphics::form::item::ABCustomItemCommandListener_jstatics);

