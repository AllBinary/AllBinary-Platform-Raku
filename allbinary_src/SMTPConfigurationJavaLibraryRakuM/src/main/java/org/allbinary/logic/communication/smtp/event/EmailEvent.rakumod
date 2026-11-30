# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event
use v6.d;
need JR;
need java::lang::Object;
need java::util::EventObject;
my $jci_EmailEvent;

class org::allbinary::logic::communication::smtp::event::EmailEvent is java::util::EventObject {
    has $.jf_emailInfo is rw = Any;
    has $.jf_userEmailEventNameData is rw = Any;
    has $.jf_attempts is rw = 0;

    submethod TWEAK() { $jci_EmailEvent or org::allbinary::logic::communication::smtp::event::EmailEvent.jclinit; }

    method jclinit() {
        return if $jci_EmailEvent;
        $jci_EmailEvent = True;
        java::util::EventObject.jclinit;
    }

    method initFields_EmailEvent() {
        self;
    }
    method jinit_EmailEvent_4($emailEventHandler is copy, $userEmailEventNameData is copy, $emailInfo is copy, $attempts is copy) {
        self.jinit_EventObject_1($emailEventHandler);
        self.initFields_EmailEvent();
        $!jf_userEmailEventNameData = $userEmailEventNameData;
        $!jf_emailInfo = $emailInfo;
        self;
    }
    method getEmailInfo_0() {
        return $!jf_emailInfo;
    }
    method getAttempts_0() {
        return $!jf_attempts;
    }
    method setAttempts_1($attempts is copy) {
        $!jf_attempts = $attempts;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1("EmailEvent Log: \n");
        $stringBuffer.append_1('Event Name: ');
        $stringBuffer.append_1($!jf_userEmailEventNameData.toString_0());
        $stringBuffer.append_1(self.getEmailInfo_0().toString_0());
        $stringBuffer.append_1("\nNumber of Attempts: ");
        $stringBuffer.appendint_1(self.getAttempts_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::communication::smtp::event::EmailEvent', org::allbinary::logic::communication::smtp::event::EmailEvent);

