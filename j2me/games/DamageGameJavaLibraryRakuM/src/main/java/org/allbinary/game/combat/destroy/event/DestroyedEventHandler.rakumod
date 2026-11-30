# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_DestroyedEventHandler;
my $jsf_DestroyedEventHandler__instance = Any;

class org::allbinary::game::combat::destroy::event::DestroyedEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_DestroyedEventHandler or org::allbinary::game::combat::destroy::event::DestroyedEventHandler.jclinit; }

    method jclinit() {
        return if $jci_DestroyedEventHandler;
        $jci_DestroyedEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_DestroyedEventHandler__instance = JR.c('org::allbinary::game::combat::destroy::event::DestroyedEventHandler').new.jinit_DestroyedEventHandler_0();
    }
    method jsget_instance() is rw { $jci_DestroyedEventHandler or org::allbinary::game::combat::destroy::event::DestroyedEventHandler.jclinit; $jsf_DestroyedEventHandler__instance }

    method initFields_DestroyedEventHandler() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_DestroyedEventHandler or org::allbinary::game::combat::destroy::event::DestroyedEventHandler.jclinit;
        return $jsf_DestroyedEventHandler__instance;
    }
    method jinit_DestroyedEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_DestroyedEventHandler();
        self;
    }
    method addListener_1($collidableDestroyableDamageableLayer is copy) {
        if ((!$!jf_list.contains_1($collidableDestroyableDamageableLayer))) {
            $!jf_list.add_1($collidableDestroyableDamageableLayer);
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
                my $collidableDestroyableDamageableLayer = $!jf_list.jf_objectArray[$index];
                $collidableDestroyableDamageableLayer.onDestroyed_1($eventObject);
                CATCH { default {
                    my $jcaughtN74338 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN74338, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN74338;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN74338);
                    }
                } }
            }
        }
        }
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::fireEvent_1($eventObject);
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $destroyedEventListenerInterface = $eventListenerInterface;
        $destroyedEventListenerInterface.onDestroyed_1($eventObject);
    }
}


JR.register('org::allbinary::game::combat::destroy::event::DestroyedEventHandler', org::allbinary::game::combat::destroy::event::DestroyedEventHandler);

