# Generated Code Do Not Modify
# package org.allbinary.game.multiplayer.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_RemoteInfo;
my $jsf_RemoteInfo__NEW_PLAYER_ID = 0;
my $jsf_RemoteInfo__REMOTE_INFO = Any;

class org::allbinary::game::multiplayer::layer::RemoteInfo is java::lang::Object {

    submethod TWEAK() { $jci_RemoteInfo or org::allbinary::game::multiplayer::layer::RemoteInfo.jclinit; }

    method jclinit() {
        return if $jci_RemoteInfo;
        $jci_RemoteInfo = True;
        $jsf_RemoteInfo__REMOTE_INFO = JR.c('org::allbinary::game::multiplayer::layer::RemoteInfo').new.jinit_RemoteInfo_4(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.i32(-1), JR.i32(-1), $jsf_RemoteInfo__NEW_PLAYER_ID);
    }
    method jsget_NEW_PLAYER_ID() is rw { $jci_RemoteInfo or org::allbinary::game::multiplayer::layer::RemoteInfo.jclinit; $jsf_RemoteInfo__NEW_PLAYER_ID }
    method jsget_REMOTE_INFO() is rw { $jci_RemoteInfo or org::allbinary::game::multiplayer::layer::RemoteInfo.jclinit; $jsf_RemoteInfo__REMOTE_INFO }

    method initFields_RemoteInfo() {
        self;
    }
    method jinit_RemoteInfo_4($username is copy, $actorSessionId is copy, $playerInputId is copy, $id is copy) {
        self.jinit_Object_0();
        self.initFields_RemoteInfo();
        self;
    }
}


JR.register('org::allbinary::game::multiplayer::layer::RemoteInfo', org::allbinary::game::multiplayer::layer::RemoteInfo);

