# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me
use v6.d;
need JR;
need java::lang::Object;
my $jci_StatusFactory;
my $jsf_StatusFactory__instance = Any;

class org::allbinary::graphics::j2me::StatusFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_SETSTATUS is rw = Any;
    has $.jf_STATUS_LABEL is rw = Any;

    submethod TWEAK() { $jci_StatusFactory or org::allbinary::graphics::j2me::StatusFactory.jclinit; }

    method jclinit() {
        return if $jci_StatusFactory;
        $jci_StatusFactory = True;
        $jsf_StatusFactory__instance = JR.c('org::allbinary::graphics::j2me::StatusFactory').new.jinit_StatusFactory_0();
    }
    method jsget_instance() is rw { $jci_StatusFactory or org::allbinary::graphics::j2me::StatusFactory.jclinit; $jsf_StatusFactory__instance }

    method initFields_StatusFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_SETSTATUS = 'setStatus';
        $!jf_STATUS_LABEL = 'Status: ';
        self;
    }

    method jinit_StatusFactory_0() {
        self.jinit_Object_0();
        self.initFields_StatusFactory();
        self;
    }
    method getInstance_0() {
        $jci_StatusFactory or org::allbinary::graphics::j2me::StatusFactory.jclinit;
        return $jsf_StatusFactory__instance;
    }
    method setStatusNoLog_1($status is copy) {
        JR.c('org::allbinary::graphics::j2me::MyFrame').jsget_statusJLabel.setText_1($status);
    }
    method setStatus_1($status is copy) {
        self.setStatusNoLog_1($status);
        $!jf_logUtil.putF_3((JR.s($!jf_STATUS_LABEL) ~ JR.s($status)), self, $!jf_SETSTATUS);
    }
}


JR.register('org::allbinary::graphics::j2me::StatusFactory', org::allbinary::graphics::j2me::StatusFactory);

