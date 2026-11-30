# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
my $jci_MultipassState;

class org::allbinary::media::graphics::geography::pathfinding::MultipassState is java::lang::Object {
    has $.jf_step is rw = 0;
    has $.jf_iteration is rw = 0;
    has $.jf_iteration2 is rw = 0;

    submethod TWEAK() { $jci_MultipassState or org::allbinary::media::graphics::geography::pathfinding::MultipassState.jclinit; }

    method jclinit() {
        return if $jci_MultipassState;
        $jci_MultipassState = True;
    }

    method initFields_MultipassState() {
        self;
    }

    method jinit_MultipassState_0() {
        self.jinit_Object_0();
        self.initFields_MultipassState();
        self;
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::MultipassState', org::allbinary::media::graphics::geography::pathfinding::MultipassState);

