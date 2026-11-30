# Generated Code Do Not Modify
# package org.allbinary.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_AudioContentTypeData;

class org::allbinary::audio::AudioContentTypeData is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_AudioContentTypeData or org::allbinary::audio::AudioContentTypeData.jclinit; }

    method jclinit() {
        return if $jci_AudioContentTypeData;
        $jci_AudioContentTypeData = True;
    }

    method initFields_AudioContentTypeData() {
        self;
    }
    method jinit_AudioContentTypeData_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_AudioContentTypeData();
        $!jf_name = $name;
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::audio::AudioContentTypeData', org::allbinary::audio::AudioContentTypeData);

