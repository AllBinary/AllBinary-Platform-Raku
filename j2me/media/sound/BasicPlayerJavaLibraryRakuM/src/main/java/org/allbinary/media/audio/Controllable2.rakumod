# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_Controllable2;

role org::allbinary::media::audio::Controllable2 {
}

class org::allbinary::media::audio::Controllable2_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_Controllable2;
        $jci_Controllable2 = True;
    }
    
}


JR.register('org::allbinary::media::audio::Controllable2', org::allbinary::media::audio::Controllable2);
JR.register('org::allbinary::media::audio::Controllable2_jstatics', org::allbinary::media::audio::Controllable2_jstatics);
#jdeclare: setVolume_2

