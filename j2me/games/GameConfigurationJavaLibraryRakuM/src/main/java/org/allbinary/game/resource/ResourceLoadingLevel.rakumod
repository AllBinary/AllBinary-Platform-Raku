# Generated Code Do Not Modify
# package org.allbinary.game.resource
use v6.d;
need JR;
need java::lang::Object;
my $jci_ResourceLoadingLevel;

class org::allbinary::game::resource::ResourceLoadingLevel is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_level is rw = 0;

    submethod TWEAK() { $jci_ResourceLoadingLevel or org::allbinary::game::resource::ResourceLoadingLevel.jclinit; }

    method jclinit() {
        return if $jci_ResourceLoadingLevel;
        $jci_ResourceLoadingLevel = True;
    }

    method initFields_ResourceLoadingLevel() {
        self;
    }
    method jinit_ResourceLoadingLevel_2($name is copy, $level is copy) {
        self.jinit_Object_0();
        self.initFields_ResourceLoadingLevel();
        $!jf_name = $name;
        $!jf_level = $level;
        self;
    }
    method getLevel_0() {
        return $!jf_level;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::game::resource::ResourceLoadingLevel', org::allbinary::game::resource::ResourceLoadingLevel);

