# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_TextItemNumberVisitor;

class org::allbinary::graphics::form::item::validation::TextItemNumberVisitor is org::allbinary::logic::util::visitor::Visitor {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TextItemNumberVisitor or org::allbinary::graphics::form::item::validation::TextItemNumberVisitor.jclinit; }

    method jclinit() {
        return if $jci_TextItemNumberVisitor;
        $jci_TextItemNumberVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_TextItemNumberVisitor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TextItemNumberVisitor_0() {
        self.jinit_Visitor_0();
        self.initFields_TextItemNumberVisitor();
        self;
    }
    method visit_1($anyType is copy) {
        my $value = $anyType;
        if (($value.length_0() < 2)) {
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            if ($stringValidationUtil.isNumber_1($value)) {
                return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
            } else {
                {
                    JR.c('org::allbinary::game::input::TextNotificationUtil').getInstance_0().fireError_1('Numbers Only');
                    CATCH { default {
                        my $jcaughtN68635 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN68635, JR.c('java::lang::Exception'))) {
                            my $e = $jcaughtN68635;
                    my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                    $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_VISIT, $e);
                        } else {
                            JR.throw($jcaughtN68635);
                        }
                    } }
                }
                return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE;
            }
        } else {
            return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE;
        }
    }
}


JR.register('org::allbinary::graphics::form::item::validation::TextItemNumberVisitor', org::allbinary::graphics::form::item::validation::TextItemNumberVisitor);

