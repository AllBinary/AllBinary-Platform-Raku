# Generated Code Do Not Modify
# package org.allbinary.game.terrain
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_TerrainEventHandler;
my $jsf_TerrainEventHandler__hashtable = Any;

class org::allbinary::game::terrain::TerrainEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_TerrainEventHandler or org::allbinary::game::terrain::TerrainEventHandler.jclinit; }

    method jclinit() {
        return if $jci_TerrainEventHandler;
        $jci_TerrainEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_TerrainEventHandler__hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE;
    }
    method jsget_hashtable() is rw { $jci_TerrainEventHandler or org::allbinary::game::terrain::TerrainEventHandler.jclinit; $jsf_TerrainEventHandler__hashtable }

    method initFields_TerrainEventHandler() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method init_0() {
        $jci_TerrainEventHandler or org::allbinary::game::terrain::TerrainEventHandler.jclinit;
        $jsf_TerrainEventHandler__hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
    }
    method getInstance_1($anyType is copy) {
        $jci_TerrainEventHandler or org::allbinary::game::terrain::TerrainEventHandler.jclinit;
        my $eventHandlerCanBeNull = $jsf_TerrainEventHandler__hashtable.get_1($anyType);
        if ((!($eventHandlerCanBeNull).defined)) {
            $eventHandlerCanBeNull = JR.c('org::allbinary::game::terrain::TerrainEventHandler').new.jinit_TerrainEventHandler_0();
            $jsf_TerrainEventHandler__hashtable.put_2($anyType, $eventHandlerCanBeNull);
        }
        return $eventHandlerCanBeNull;
    }
    method jinit_TerrainEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_TerrainEventHandler();
        self;
    }
    method addListener_1($terrainEventListener is copy) {
        if ((!$!jf_list.contains_1($terrainEventListener))) {
            $!jf_list.add_1($terrainEventListener);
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
                my $terrainEventListener = $!jf_list.get_1($index);
                $terrainEventListener.onTerrainEvent_1($eventObject);
                CATCH { default {
                    my $jcaughtN69428 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69428, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN69428;
                self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_FIRE_EVENT, $e);
                    } else {
                        JR.throw($jcaughtN69428);
                    }
                } }
            }
        }
        }
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::fireEvent_1($eventObject);
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $terrainEventListenerInterface = $eventListenerInterface;
        $terrainEventListenerInterface.onTerrainEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::terrain::TerrainEventHandler', org::allbinary::game::terrain::TerrainEventHandler);

