# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_LimitCommandsVisitor;

class org::allbinary::graphics::form::item::LimitCommandsVisitor is org::allbinary::logic::util::visitor::Visitor {
    has $.jf_isNotSmallDisplay is rw = False;

    submethod TWEAK() { $jci_LimitCommandsVisitor or org::allbinary::graphics::form::item::LimitCommandsVisitor.jclinit; }

    method jclinit() {
        return if $jci_LimitCommandsVisitor;
        $jci_LimitCommandsVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_LimitCommandsVisitor() {
        self;
    }
    method jinit_LimitCommandsVisitor_0() {
        self.jinit_Visitor_0();
        self.initFields_LimitCommandsVisitor();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_isNotSmallDisplay = ((($displayInfo.isPortrait_0() && ($displayInfo.getLastHeight_0() > JR.c('org::allbinary::graphics::form::ScreenInfo').getInstance_0().jf_SMALL_WIDTH))) || (((!$displayInfo.isPortrait_0()) && ($displayInfo.getLastHeight_0() > JR.c('org::allbinary::graphics::form::ScreenInfo').getInstance_0().jf_SMALL_HEIGHT))));
        self;
    }
    method visit_1($anyType is copy) {
        my $command = $anyType;
        my $booleanFactory = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0();
        if (((($!jf_isNotSmallDisplay || ($command.getPriority_0() == 1)) || (JR.same($command, JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_EXIT_COMMAND))) || (JR.same($command, JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_EXIT_WITHOUT_PROGRESS_COMMAND)))) {
            return $booleanFactory.jf_TRUE;
        } else {
            return $booleanFactory.jf_FALSE;
        }
    }
}


JR.register('org::allbinary::graphics::form::item::LimitCommandsVisitor', org::allbinary::graphics::form::item::LimitCommandsVisitor);

