# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_CapitalEventHandlerFactory;
my $jsf_CapitalEventHandlerFactory__capitalEventHandlerArray = Any;

class org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory is java::lang::Object {

    submethod TWEAK() { $jci_CapitalEventHandlerFactory or org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory.jclinit; }

    method jclinit() {
        return if $jci_CapitalEventHandlerFactory;
        $jci_CapitalEventHandlerFactory = True;
        $jsf_CapitalEventHandlerFactory__capitalEventHandlerArray = JR.newArray(10, Any);
        {
            my $index = JR.i32($jsf_CapitalEventHandlerFactory__capitalEventHandlerArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_CapitalEventHandlerFactory__capitalEventHandlerArray[$index] = JR.c('org::allbinary::game::layer::capital::event::CapitalEventHandler').new.jinit_CapitalEventHandler_0();
        }
        }
    }
    method jsget_capitalEventHandlerArray() is rw { $jci_CapitalEventHandlerFactory or org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory.jclinit; $jsf_CapitalEventHandlerFactory__capitalEventHandlerArray }

    method initFields_CapitalEventHandlerFactory() {
        self;
    }

    method jinit_CapitalEventHandlerFactory_0() {
        self.jinit_Object_0();
        self.initFields_CapitalEventHandlerFactory();
        self;
    }
    
    method getInstance_1($groupInterface is copy) {
        $jci_CapitalEventHandlerFactory or org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory.jclinit;
        my $groupId = $groupInterface.getGroupId_0();
        return $jsf_CapitalEventHandlerFactory__capitalEventHandlerArray[$groupId];
    }
    method removeAll_0() {
        $jci_CapitalEventHandlerFactory or org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory.jclinit;
        {
            my $index = JR.i32($jsf_CapitalEventHandlerFactory__capitalEventHandlerArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_CapitalEventHandlerFactory__capitalEventHandlerArray[$index].removeAllListeners_0();
        }
        }
    }
}


JR.register('org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory', org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory);

