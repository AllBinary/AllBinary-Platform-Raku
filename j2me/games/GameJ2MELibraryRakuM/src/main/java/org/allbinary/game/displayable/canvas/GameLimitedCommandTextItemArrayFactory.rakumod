# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameLimitedCommandTextItemArrayFactory;
my $jsf_GameLimitedCommandTextItemArrayFactory__instance = Any;

class org::allbinary::game::displayable::canvas::GameLimitedCommandTextItemArrayFactory is java::lang::Object {
    has $.jf_commandTextItemArrayFactory is rw = Any;

    submethod TWEAK() { $jci_GameLimitedCommandTextItemArrayFactory or org::allbinary::game::displayable::canvas::GameLimitedCommandTextItemArrayFactory.jclinit; }

    method jclinit() {
        return if $jci_GameLimitedCommandTextItemArrayFactory;
        $jci_GameLimitedCommandTextItemArrayFactory = True;
        $jsf_GameLimitedCommandTextItemArrayFactory__instance = JR.c('org::allbinary::game::displayable::canvas::GameLimitedCommandTextItemArrayFactory').new.jinit_GameLimitedCommandTextItemArrayFactory_0();
    }
    method jsget_instance() is rw { $jci_GameLimitedCommandTextItemArrayFactory or org::allbinary::game::displayable::canvas::GameLimitedCommandTextItemArrayFactory.jclinit; $jsf_GameLimitedCommandTextItemArrayFactory__instance }

    method initFields_GameLimitedCommandTextItemArrayFactory() {
        $!jf_commandTextItemArrayFactory = JR.c('org::allbinary::graphics::form::item::CommandTextItemArrayFactory').new.jinit_CommandTextItemArrayFactory_1(JR.c('org::allbinary::graphics::form::item::LimitCommandsVisitor').new.jinit_LimitCommandsVisitor_0());
        self;
    }

    method jinit_GameLimitedCommandTextItemArrayFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameLimitedCommandTextItemArrayFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameLimitedCommandTextItemArrayFactory or org::allbinary::game::displayable::canvas::GameLimitedCommandTextItemArrayFactory.jclinit;
        return $jsf_GameLimitedCommandTextItemArrayFactory__instance;
    }
    method getCommandTextItemArrayFactory_0() {
        return $!jf_commandTextItemArrayFactory;
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameLimitedCommandTextItemArrayFactory', org::allbinary::game::displayable::canvas::GameLimitedCommandTextItemArrayFactory);

