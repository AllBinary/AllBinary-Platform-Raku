# Generated Code Do Not Modify
# package org.allbinary.resources
use v6.d;
need JR;
need java::lang::Object;
my $jci_KeyValueFactory;
my $jsf_KeyValueFactory__instance = Any;

class org::allbinary::resources::KeyValueFactory is java::lang::Object {
    has $.jf_MAP is rw = Any;

    submethod TWEAK() { $jci_KeyValueFactory or org::allbinary::resources::KeyValueFactory.jclinit; }

    method jclinit() {
        return if $jci_KeyValueFactory;
        $jci_KeyValueFactory = True;
        $jsf_KeyValueFactory__instance = JR.c('org::allbinary::resources::KeyValueFactory').new.jinit_KeyValueFactory_0();
    }
    method jsget_instance() is rw { $jci_KeyValueFactory or org::allbinary::resources::KeyValueFactory.jclinit; $jsf_KeyValueFactory__instance }

    method initFields_KeyValueFactory() {
        $!jf_MAP = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }

    method jinit_KeyValueFactory_0() {
        self.jinit_Object_0();
        self.initFields_KeyValueFactory();
        self;
    }
    method getInstance_0() {
        $jci_KeyValueFactory or org::allbinary::resources::KeyValueFactory.jclinit;
        return $jsf_KeyValueFactory__instance;
    }
    method get_1($key is copy) {
        if ((!$!jf_MAP.containsKey_1($key))) {
            return $key;
        }
        return $!jf_MAP.get_1($key);
    }
}


JR.register('org::allbinary::resources::KeyValueFactory', org::allbinary::resources::KeyValueFactory);

