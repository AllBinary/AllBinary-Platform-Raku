# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_TimeBaseInterface;

role org::allbinary::media::audio::TimeBaseInterface {
}

class org::allbinary::media::audio::TimeBaseInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TimeBaseInterface;
        $jci_TimeBaseInterface = True;
    }
    
    
}


JR.register('org::allbinary::media::audio::TimeBaseInterface', org::allbinary::media::audio::TimeBaseInterface);
JR.register('org::allbinary::media::audio::TimeBaseInterface_jstatics', org::allbinary::media::audio::TimeBaseInterface_jstatics);
#jdeclare: getTimeBase_0 setTimeBase_1

