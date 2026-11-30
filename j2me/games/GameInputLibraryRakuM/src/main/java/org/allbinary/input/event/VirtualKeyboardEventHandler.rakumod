# Generated Code Do Not Modify
# package org.allbinary.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_VirtualKeyboardEventHandler;
my $jsf_VirtualKeyboardEventHandler__gameKeyEventHandler = Any;

class org::allbinary::input::event::VirtualKeyboardEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_SHOW_EVENT is rw = Any;
    has $.jf_HIDE_EVENT is rw = Any;

    submethod TWEAK() { $jci_VirtualKeyboardEventHandler or org::allbinary::input::event::VirtualKeyboardEventHandler.jclinit; }

    method jclinit() {
        return if $jci_VirtualKeyboardEventHandler;
        $jci_VirtualKeyboardEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_VirtualKeyboardEventHandler__gameKeyEventHandler = JR.c('org::allbinary::input::event::VirtualKeyboardEventHandler').new.jinit_VirtualKeyboardEventHandler_0();
    }
    method jsget_gameKeyEventHandler() is rw { $jci_VirtualKeyboardEventHandler or org::allbinary::input::event::VirtualKeyboardEventHandler.jclinit; $jsf_VirtualKeyboardEventHandler__gameKeyEventHandler }

    method initFields_VirtualKeyboardEventHandler() {
        $!jf_SHOW_EVENT = JR.c('org::allbinary::input::event::VirtualKeyboardEvent').new.jinit_VirtualKeyboardEvent_1(JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE);
        $!jf_HIDE_EVENT = JR.c('org::allbinary::input::event::VirtualKeyboardEvent').new.jinit_VirtualKeyboardEvent_1(JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        self;
    }
    method jinit_VirtualKeyboardEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_VirtualKeyboardEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_VirtualKeyboardEventHandler or org::allbinary::input::event::VirtualKeyboardEventHandler.jclinit;
        return $jsf_VirtualKeyboardEventHandler__gameKeyEventHandler;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $virtualKeyboardEventListenerInterface = $eventListenerInterface;
        $virtualKeyboardEventListenerInterface.onVirtualKeyboardEvent_1($eventObject);
    }
    method open_0() {
        {
            JR.c('java::lang::Thread').sleep_1(120);
            self.fireEvent_1($!jf_SHOW_EVENT);
            CATCH { default {
                my $jcaughtN69196 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69196, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69196;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'open', $e);
                } else {
                    JR.throw($jcaughtN69196);
                }
            } }
        }
    }
    method close_0() {
        {
            JR.c('java::lang::Thread').sleep_1(120);
            self.fireEvent_1($!jf_HIDE_EVENT);
            CATCH { default {
                my $jcaughtN69379 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69379, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69379;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CLOSE, $e);
                } else {
                    JR.throw($jcaughtN69379);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::event::VirtualKeyboardEventHandler', org::allbinary::input::event::VirtualKeyboardEventHandler);

