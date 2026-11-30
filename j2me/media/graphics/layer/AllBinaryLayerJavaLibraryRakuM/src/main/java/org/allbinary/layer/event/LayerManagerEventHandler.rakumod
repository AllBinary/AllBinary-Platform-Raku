# Generated Code Do Not Modify
# package org.allbinary.layer.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_LayerManagerEventHandler;
my $jsf_LayerManagerEventHandler__instance = Any;

class org::allbinary::layer::event::LayerManagerEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;
    has $.jf_CREATE is rw = Any;
    has $.jf_DELETE is rw = Any;

    submethod TWEAK() { $jci_LayerManagerEventHandler or org::allbinary::layer::event::LayerManagerEventHandler.jclinit; }

    method jclinit() {
        return if $jci_LayerManagerEventHandler;
        $jci_LayerManagerEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_LayerManagerEventHandler__instance = JR.c('org::allbinary::layer::event::LayerManagerEventHandler').new.jinit_LayerManagerEventHandler_0();
    }
    method jsget_instance() is rw { $jci_LayerManagerEventHandler or org::allbinary::layer::event::LayerManagerEventHandler.jclinit; $jsf_LayerManagerEventHandler__instance }

    method initFields_LayerManagerEventHandler() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_CREATE = 'Create';
        $!jf_DELETE = 'Delete';
        self;
    }
    method getInstance_0() {
        $jci_LayerManagerEventHandler or org::allbinary::layer::event::LayerManagerEventHandler.jclinit;
        return $jsf_LayerManagerEventHandler__instance;
    }
    method jinit_LayerManagerEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_LayerManagerEventHandler();
        self;
    }
    method addListener_1($layerManagerEventListener is copy) {
        if ((!$!jf_list.contains_1($layerManagerEventListener))) {
            $!jf_list.add_1($layerManagerEventListener);
        }
    }
    method removeAllListeners_0() {
        $!jf_list.clear_0();
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::removeAllListeners_0();
    }
    method removeListener_1($eventListenerInterface is copy) {
        $!jf_list.remove_1($eventListenerInterface);
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::removeListener_1($eventListenerInterface);
    }
    method fireEvent_1($eventObject is copy) {
        {
            my $index = $!jf_list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            {
                my $layerManagerEventListener = $!jf_list.jf_objectArray[$index];
                $layerManagerEventListener.onCreateLayerManagerEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN68386 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN68386, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN68386;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN68386);
                    }
                } }
            }
        }
        }
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::fireEvent_1($eventObject);
    }
    method fireDeleteEvent_1($eventObject is copy) {
        {
            my $index = $!jf_list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            {
                my $layerManagerEventListener = $!jf_list.jf_objectArray[$index];
                $layerManagerEventListener.onDeleteLayerManagerEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN68878 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN68878, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN68878;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN68878);
                    }
                } }
            }
        }
        }
        my $eventListenerInterfaceList = self.jf_eventListenerInterfaceList;
        my $eventListenerInterface = Any;
        my $layerManagerEventListenerInterface = Any;
        my $listenerIndex = 0;
        while (($listenerIndex < $eventListenerInterfaceList.size_0())) {
            {
                $eventListenerInterface = $eventListenerInterfaceList.jf_objectArray[$listenerIndex];
                $layerManagerEventListenerInterface = ($eventListenerInterface);
                $layerManagerEventListenerInterface.onDeleteLayerManagerEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN69320 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69320, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN69320;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN69320);
                    }
                } }
            }
            JR.inc('INT', $listenerIndex, 1);
        }
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $layerManagerEventListenerInterface = ($eventListenerInterface);
        $layerManagerEventListenerInterface.onCreateLayerManagerEvent_1($eventObject);
    }
}


JR.register('org::allbinary::layer::event::LayerManagerEventHandler', org::allbinary::layer::event::LayerManagerEventHandler);

