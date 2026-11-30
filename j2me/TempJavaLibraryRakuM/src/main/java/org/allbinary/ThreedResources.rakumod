# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThreedResources;
my $jsf_ThreedResources__threedResources = Any;

class org::allbinary::ThreedResources is java::lang::Object {

    submethod TWEAK() { $jci_ThreedResources or org::allbinary::ThreedResources.jclinit; }

    method jclinit() {
        return if $jci_ThreedResources;
        $jci_ThreedResources = True;
        $jsf_ThreedResources__threedResources = JR.c('org::allbinary::ThreedResources').new.jinit_ThreedResources_0();
    }
    method jsget_threedResources() is rw { $jci_ThreedResources or org::allbinary::ThreedResources.jclinit; $jsf_ThreedResources__threedResources }

    method initFields_ThreedResources() {
        self;
    }

    method jinit_ThreedResources_0() {
        self.jinit_Object_0();
        self.initFields_ThreedResources();
        self;
    }
    method getThreedResources_0() {
        $jci_ThreedResources or org::allbinary::ThreedResources.jclinit;
        return $jsf_ThreedResources__threedResources;
    }
    method add_0() {
    }
}


JR.register('org::allbinary::ThreedResources', org::allbinary::ThreedResources);

