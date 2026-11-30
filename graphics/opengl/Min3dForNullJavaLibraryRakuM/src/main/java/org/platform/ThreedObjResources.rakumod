# Generated Code Do Not Modify
# package org.platform
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThreedObjResources;
my $jsf_ThreedObjResources__instance = Any;

class org::platform::ThreedObjResources is java::lang::Object {
    has $.jf_hashtable is rw = Any;

    submethod TWEAK() { $jci_ThreedObjResources or org::platform::ThreedObjResources.jclinit; }

    method jclinit() {
        return if $jci_ThreedObjResources;
        $jci_ThreedObjResources = True;
        $jsf_ThreedObjResources__instance = JR.c('org::platform::ThreedObjResources').new.jinit_ThreedObjResources_0();
    }
    method jsget_instance() is rw { $jci_ThreedObjResources or org::platform::ThreedObjResources.jclinit; $jsf_ThreedObjResources__instance }

    method initFields_ThreedObjResources() {
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }

    method jinit_ThreedObjResources_0() {
        self.jinit_Object_0();
        self.initFields_ThreedObjResources();
        self;
    }
    method getInstance_0() {
        $jci_ThreedObjResources or org::platform::ThreedObjResources.jclinit;
        return $jsf_ThreedObjResources__instance;
    }
    method get_1($resourceName is copy) {
        my $resourceName2 = $!jf_hashtable.get_1($resourceName);
        if ((($resourceName2).defined)) {
            return $resourceName2;
        }
        return $resourceName;
    }
}


JR.register('org::platform::ThreedObjResources', org::platform::ThreedObjResources);

