# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_MyCanvasEventService;
my $jsf_MyCanvasEventService__listenerList = Any;
my $jsf_MyCanvasEventService__DELETE = 'delete';
my $jsf_MyCanvasEventService__DUPLICATE = 'duplicate';
my $jsf_MyCanvasEventService__SELECT = 'select';
my $jsf_MyCanvasEventService__ROTATE = 'rotate';
my $jsf_MyCanvasEventService__EXPLODE = 'explode';
my $jsf_MyCanvasEventService__AUTOEXPLODE = 'autoExplode';
my $jsf_MyCanvasEventService__CENTER = 'center';

class org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService is java::lang::Object {

    submethod TWEAK() { $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit; }

    method jclinit() {
        return if $jci_MyCanvasEventService;
        $jci_MyCanvasEventService = True;
        $jsf_MyCanvasEventService__listenerList = JR.c('javax::swing::event::EventListenerList').new.jinit_EventListenerList_0();
    }
    method jsget_listenerList() is rw { $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit; $jsf_MyCanvasEventService__listenerList }
    method jsget_DELETE() is rw { $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit; $jsf_MyCanvasEventService__DELETE }
    method jsget_DUPLICATE() is rw { $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit; $jsf_MyCanvasEventService__DUPLICATE }
    method jsget_SELECT() is rw { $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit; $jsf_MyCanvasEventService__SELECT }
    method jsget_ROTATE() is rw { $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit; $jsf_MyCanvasEventService__ROTATE }
    method jsget_EXPLODE() is rw { $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit; $jsf_MyCanvasEventService__EXPLODE }
    method jsget_AUTOEXPLODE() is rw { $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit; $jsf_MyCanvasEventService__AUTOEXPLODE }
    method jsget_CENTER() is rw { $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit; $jsf_MyCanvasEventService__CENTER }

    method initFields_MyCanvasEventService() {
        self;
    }
    method jinit_MyCanvasEventService_0() {
        self.jinit_Object_0();
        self.initFields_MyCanvasEventService();
        self;
    }
    method addListener_1($listener is copy) {
        $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit;
        $jsf_MyCanvasEventService__listenerList.add_2((JR.getClass($listener)), $listener);
    }
    method removeListener_1($listener is copy) {
        $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit;
        $jsf_MyCanvasEventService__listenerList.remove_2((JR.getClass($listener)), $listener);
    }
    method fire_1($evt is copy) {
        $jci_MyCanvasEventService or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService.jclinit;
        my $listeners = $jsf_MyCanvasEventService__listenerList.getListenerList_0();
        {
            my $i = 0;
            loop (; ($i < $listeners.elems); $i = JR.i32($i + 2)) {
            if ((JR.same($listeners[$i], JR.getClass($listeners[JR.i32($i + 1)])))) {
                if (($evt.getCommand_0().compareTo_1($jsf_MyCanvasEventService__DELETE) == 0)) {
                    ($listeners[JR.i32($i + 1)]).delete_1($evt);
                } elsif (($evt.getCommand_0().compareTo_1($jsf_MyCanvasEventService__DUPLICATE) == 0)) {
                    ($listeners[JR.i32($i + 1)]).duplicate_1($evt);
                } elsif (($evt.getCommand_0().compareTo_1($jsf_MyCanvasEventService__SELECT) == 0)) {
                    ($listeners[JR.i32($i + 1)]).select_1($evt);
                } elsif (($evt.getCommand_0().compareTo_1($jsf_MyCanvasEventService__ROTATE) == 0)) {
                    ($listeners[JR.i32($i + 1)]).rotate_1($evt);
                } elsif (($evt.getCommand_0().compareTo_1($jsf_MyCanvasEventService__EXPLODE) == 0)) {
                    ($listeners[JR.i32($i + 1)]).explode_1($evt);
                } elsif (($evt.getCommand_0().compareTo_1($jsf_MyCanvasEventService__AUTOEXPLODE) == 0)) {
                    ($listeners[JR.i32($i + 1)]).autoExplode_1($evt);
                } elsif (($evt.getCommand_0().compareTo_1($jsf_MyCanvasEventService__CENTER) == 0)) {
                    ($listeners[JR.i32($i + 1)]).center_1($evt);
                }
            }
        }
        }
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService', org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService);

