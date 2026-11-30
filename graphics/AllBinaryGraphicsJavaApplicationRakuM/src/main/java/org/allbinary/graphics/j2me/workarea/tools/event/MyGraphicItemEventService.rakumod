# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_MyGraphicItemEventService;
my $jsf_MyGraphicItemEventService__listenerList = Any;
my $jsf_MyGraphicItemEventService__DELETE = 'delete';
my $jsf_MyGraphicItemEventService__DESELECT = 'deselect';
my $jsf_MyGraphicItemEventService__SELECT = 'select';
my $jsf_MyGraphicItemEventService__DUPLICATE = 'duplicate';
my $jsf_MyGraphicItemEventService__ROTATE = 'rotate';

class org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService is java::lang::Object {

    submethod TWEAK() { $jci_MyGraphicItemEventService or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService.jclinit; }

    method jclinit() {
        return if $jci_MyGraphicItemEventService;
        $jci_MyGraphicItemEventService = True;
        $jsf_MyGraphicItemEventService__listenerList = JR.c('javax::swing::event::EventListenerList').new.jinit_EventListenerList_0();
    }
    method jsget_listenerList() is rw { $jci_MyGraphicItemEventService or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService.jclinit; $jsf_MyGraphicItemEventService__listenerList }
    method jsget_DELETE() is rw { $jci_MyGraphicItemEventService or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService.jclinit; $jsf_MyGraphicItemEventService__DELETE }
    method jsget_DESELECT() is rw { $jci_MyGraphicItemEventService or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService.jclinit; $jsf_MyGraphicItemEventService__DESELECT }
    method jsget_SELECT() is rw { $jci_MyGraphicItemEventService or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService.jclinit; $jsf_MyGraphicItemEventService__SELECT }
    method jsget_DUPLICATE() is rw { $jci_MyGraphicItemEventService or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService.jclinit; $jsf_MyGraphicItemEventService__DUPLICATE }
    method jsget_ROTATE() is rw { $jci_MyGraphicItemEventService or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService.jclinit; $jsf_MyGraphicItemEventService__ROTATE }

    method initFields_MyGraphicItemEventService() {
        self;
    }
    method jinit_MyGraphicItemEventService_0() {
        self.jinit_Object_0();
        self.initFields_MyGraphicItemEventService();
        self;
    }
    method addListener_1($listener is copy) {
        $jci_MyGraphicItemEventService or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService.jclinit;
        $jsf_MyGraphicItemEventService__listenerList.add_2((JR.getClass($listener)), $listener);
    }
    method removeListener_1($listener is copy) {
        $jci_MyGraphicItemEventService or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService.jclinit;
        $jsf_MyGraphicItemEventService__listenerList.remove_2((JR.getClass($listener)), $listener);
    }
    method fire_1($evt is copy) {
        $jci_MyGraphicItemEventService or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService.jclinit;
        my $listeners = $jsf_MyGraphicItemEventService__listenerList.getListenerList_0();
        {
            my $i = 0;
            loop (; ($i < $listeners.elems); $i = JR.i32($i + 2)) {
            if ((JR.same($listeners[$i], JR.getClass($listeners[JR.i32($i + 1)])))) {
                if (($evt.getCommand_0().compareTo_1($jsf_MyGraphicItemEventService__SELECT) == 0)) {
                    ($listeners[JR.i32($i + 1)]).highlight_1($evt);
                } elsif (($evt.getCommand_0().compareTo_1($jsf_MyGraphicItemEventService__DESELECT) == 0)) {
                    ($listeners[JR.i32($i + 1)]).deselect_1($evt);
                } elsif (($evt.getCommand_0().compareTo_1($jsf_MyGraphicItemEventService__DELETE) == 0)) {
                    ($listeners[JR.i32($i + 1)]).delete_1($evt);
                } elsif (($evt.getCommand_0().compareTo_1($jsf_MyGraphicItemEventService__DUPLICATE) == 0)) {
                    ($listeners[JR.i32($i + 1)]).duplicate_1($evt);
                } elsif (($evt.getCommand_0().compareTo_1($jsf_MyGraphicItemEventService__ROTATE) == 0)) {
                    ($listeners[JR.i32($i + 1)]).rotate_1($evt);
                }
            }
        }
        }
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService', org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService);

