# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_GeographicMapEventHandler;
my $jsf_GeographicMapEventHandler__instance = Any;

class org::allbinary::media::graphics::geography::map::GeographicMapEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_GeographicMapEventHandler or org::allbinary::media::graphics::geography::map::GeographicMapEventHandler.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapEventHandler;
        $jci_GeographicMapEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_GeographicMapEventHandler__instance = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapEventHandler').new.jinit_GeographicMapEventHandler_0();
    }
    method jsget_instance() is rw { $jci_GeographicMapEventHandler or org::allbinary::media::graphics::geography::map::GeographicMapEventHandler.jclinit; $jsf_GeographicMapEventHandler__instance }

    method initFields_GeographicMapEventHandler() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_GeographicMapEventHandler or org::allbinary::media::graphics::geography::map::GeographicMapEventHandler.jclinit;
        return $jsf_GeographicMapEventHandler__instance;
    }
    method jinit_GeographicMapEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_GeographicMapEventHandler();
        self;
    }
    method addListener_1($gameLayer is copy) {
        if ((!$!jf_list.contains_1($gameLayer))) {
            $!jf_list.add_1($gameLayer);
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
    method fireEvent_0() {
        {
            my $index = $!jf_list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            {
                my $gameLayer = $!jf_list.get_1($index);
                $gameLayer.move_0();
                CATCH { default {
                    my $jcaughtN69969 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69969, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN69969;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN69969);
                    }
                } }
            }
        }
        }
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapEventHandler', org::allbinary::media::graphics::geography::map::GeographicMapEventHandler);

