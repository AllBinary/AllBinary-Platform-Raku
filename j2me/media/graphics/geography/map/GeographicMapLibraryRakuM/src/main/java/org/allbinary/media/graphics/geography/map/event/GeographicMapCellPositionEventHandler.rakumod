# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_GeographicMapCellPositionEventHandler;
my $jsf_GeographicMapCellPositionEventHandler__instance = Any;

class org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_GeographicMapCellPositionEventHandler or org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellPositionEventHandler;
        $jci_GeographicMapCellPositionEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_GeographicMapCellPositionEventHandler__instance = JR.c('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler').new.jinit_GeographicMapCellPositionEventHandler_0();
    }
    method jsget_instance() is rw { $jci_GeographicMapCellPositionEventHandler or org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler.jclinit; $jsf_GeographicMapCellPositionEventHandler__instance }

    method initFields_GeographicMapCellPositionEventHandler() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_GeographicMapCellPositionEventHandler or org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler.jclinit;
        return $jsf_GeographicMapCellPositionEventHandler__instance;
    }
    method jinit_GeographicMapCellPositionEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_GeographicMapCellPositionEventHandler();
        self;
    }
    method addListener_1($miniMapLayer is copy) {
        if ((!$!jf_list.contains_1($miniMapLayer))) {
            $!jf_list.add_1($miniMapLayer);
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
                my $miniMapLayer = $!jf_list.get_1($index);
                $miniMapLayer.onGeographicMapCellPositionEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN70520 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN70520, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN70520;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN70520);
                    }
                } }
            }
        }
        }
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::fireEvent_1($eventObject);
    }
    method fireRemoveEvent_1($eventObject is copy) {
        my $list = self.jf_eventListenerInterfaceList;
        {
            my $index = $!jf_list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            {
                my $miniMapLayer = $!jf_list.get_1($index);
                $miniMapLayer.onRemoveGeographicMapCellPositionEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN70959 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN70959, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN70959;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN70959);
                    }
                } }
            }
        }
        }
        my $eventListenerInterface = Any;
        my $geographicMapCellPositionEventListenerInterface = Any;
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            {
                $eventListenerInterface = $list.get_1($index);
                $geographicMapCellPositionEventListenerInterface = ($eventListenerInterface);
                $geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN71367 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN71367, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN71367;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN71367);
                    }
                } }
            }
        }
        }
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $geographicMapCellPositionEventListenerInterface = ($eventListenerInterface);
        $geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent_1($eventObject);
    }
}


JR.register('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler', org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler);

