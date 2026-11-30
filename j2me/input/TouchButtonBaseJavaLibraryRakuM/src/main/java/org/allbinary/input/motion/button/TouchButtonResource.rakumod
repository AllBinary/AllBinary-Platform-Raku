# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchButtonResource;

class org::allbinary::input::motion::button::TouchButtonResource is java::lang::Object {
    has $.jf_RESOURCE is rw = Any;
    has $.jf_HINT is rw = Any;

    submethod TWEAK() { $jci_TouchButtonResource or org::allbinary::input::motion::button::TouchButtonResource.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonResource;
        $jci_TouchButtonResource = True;
    }

    method initFields_TouchButtonResource() {
        self;
    }
    method jinit_TouchButtonResource_2($resource is copy, $hint is copy) {
        self.jinit_Object_0();
        self.initFields_TouchButtonResource();
        $!jf_RESOURCE = $resource;
        $!jf_HINT = $hint;
        self;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonResource', org::allbinary::input::motion::button::TouchButtonResource);

