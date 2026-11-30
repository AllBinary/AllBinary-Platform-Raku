# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_DemoLimitedCommandTextItemArrayFactory;
my $jsf_DemoLimitedCommandTextItemArrayFactory__instance = Any;

class org::allbinary::game::displayable::canvas::DemoLimitedCommandTextItemArrayFactory is java::lang::Object {
    has $.jf_commandTextItemArrayFactory is rw = Any;

    submethod TWEAK() { $jci_DemoLimitedCommandTextItemArrayFactory or org::allbinary::game::displayable::canvas::DemoLimitedCommandTextItemArrayFactory.jclinit; }

    method jclinit() {
        return if $jci_DemoLimitedCommandTextItemArrayFactory;
        $jci_DemoLimitedCommandTextItemArrayFactory = True;
        $jsf_DemoLimitedCommandTextItemArrayFactory__instance = JR.c('org::allbinary::game::displayable::canvas::DemoLimitedCommandTextItemArrayFactory').new.jinit_DemoLimitedCommandTextItemArrayFactory_0();
    }
    method jsget_instance() is rw { $jci_DemoLimitedCommandTextItemArrayFactory or org::allbinary::game::displayable::canvas::DemoLimitedCommandTextItemArrayFactory.jclinit; $jsf_DemoLimitedCommandTextItemArrayFactory__instance }

    method initFields_DemoLimitedCommandTextItemArrayFactory() {
        $!jf_commandTextItemArrayFactory = JR.c('org::allbinary::graphics::form::item::CommandTextItemArrayFactory').new.jinit_CommandTextItemArrayFactory_1(JR.c('org::allbinary::graphics::form::item::LimitCommandsVisitor').new.jinit_LimitCommandsVisitor_0());
        self;
    }

    method jinit_DemoLimitedCommandTextItemArrayFactory_0() {
        self.jinit_Object_0();
        self.initFields_DemoLimitedCommandTextItemArrayFactory();
        self;
    }
    method getInstance_0() {
        $jci_DemoLimitedCommandTextItemArrayFactory or org::allbinary::game::displayable::canvas::DemoLimitedCommandTextItemArrayFactory.jclinit;
        return $jsf_DemoLimitedCommandTextItemArrayFactory__instance;
    }
    method getCommandTextItemArrayFactory_0() {
        return $!jf_commandTextItemArrayFactory;
    }
}


JR.register('org::allbinary::game::displayable::canvas::DemoLimitedCommandTextItemArrayFactory', org::allbinary::game::displayable::canvas::DemoLimitedCommandTextItemArrayFactory);

