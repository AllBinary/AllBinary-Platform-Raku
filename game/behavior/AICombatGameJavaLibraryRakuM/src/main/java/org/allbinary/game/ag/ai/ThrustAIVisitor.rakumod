# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_ThrustAIVisitor;

class org::allbinary::game::ag::ai::ThrustAIVisitor is org::allbinary::logic::util::visitor::Visitor {
    has $.jf_logUtil is rw = Any;
    has $.jf_TRUE is rw = Any;

    submethod TWEAK() { $jci_ThrustAIVisitor or org::allbinary::game::ag::ai::ThrustAIVisitor.jclinit; }

    method jclinit() {
        return if $jci_ThrustAIVisitor;
        $jci_ThrustAIVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_ThrustAIVisitor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_TRUE = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
        self;
    }
    method jinit_ThrustAIVisitor_0() {
        self.jinit_Visitor_0();
        self.initFields_ThrustAIVisitor();
        self;
    }
    method visit_1($anyType is copy) {
        {
            my $basicAI = $anyType;
            $basicAI.processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_UP);
            CATCH { default {
                my $jcaughtN75420 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75420, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75420;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_VISIT, $e);
                } else {
                    JR.throw($jcaughtN75420);
                }
            } }
        }
        return $!jf_TRUE;
    }
}


JR.register('org::allbinary::game::ag::ai::ThrustAIVisitor', org::allbinary::game::ag::ai::ThrustAIVisitor);

