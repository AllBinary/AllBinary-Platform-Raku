# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserEmailEventHandler;

class org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler is java::lang::Object {
    has $.jf_emailVector is rw = Any;
    has $.jf_emailInfo is rw = Any;
    has $.jf_userEmailEventNameData is rw = Any;

    submethod TWEAK() { $jci_UserEmailEventHandler or org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventHandler;
        $jci_UserEmailEventHandler = True;
    }

    method initFields_UserEmailEventHandler() {
        self;
    }
    method jinit_UserEmailEventHandler_0() {
        self.jinit_Object_0();
        self.initFields_UserEmailEventHandler();
        $!jf_emailVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method receiveEmailInfo_2($userEmailEventNameData is copy, $emailInfo is copy) {
        $!jf_userEmailEventNameData = $userEmailEventNameData;
        $!jf_emailInfo = $emailInfo;
        self.fireEmailEvent_0();
    }
    multi method addListener_1($vector is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }) {
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $userEmailEventListenerInterface = $vector.get_1($index);
            self.addListener_1($userEmailEventListenerInterface);
        }
        }
    }
    multi method addListener_1($emailEventListenerInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface')) }) {
        $!jf_emailVector.add_1($emailEventListenerInterface);
    }
    method removeListener_1($emailEventListenerInterface is copy) {
        $!jf_emailVector.remove_1($emailEventListenerInterface);
    }
    method fireEmailEvent_0() {
        my $emailEvent = JR.c('org::allbinary::logic::communication::smtp::event::EmailEvent').new.jinit_EmailEvent_4(self, $!jf_userEmailEventNameData, $!jf_emailInfo, 0);
        my $size = $!jf_emailVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $emailEventListenerInterface = $!jf_emailVector.get_1($index);
            $emailEventListenerInterface.onEmailSendRequest_1($emailEvent);
        }
        }
    }
}


JR.register('org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler', org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler);

