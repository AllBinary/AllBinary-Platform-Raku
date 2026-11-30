# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_SoundInterface;

role org::allbinary::media::audio::SoundInterface {
}

class org::allbinary::media::audio::SoundInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_SoundInterface;
        $jci_SoundInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::media::audio::SoundInterface', org::allbinary::media::audio::SoundInterface);
JR.register('org::allbinary::media::audio::SoundInterface_jstatics', org::allbinary::media::audio::SoundInterface_jstatics);
#jdeclare: getResource_0 getPlayerP_0 init_0

