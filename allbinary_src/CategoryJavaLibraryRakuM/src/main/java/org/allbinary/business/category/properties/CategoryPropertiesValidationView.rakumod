# Generated Code Do Not Modify
# package org.allbinary.business.category.properties
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::properties::CategoryPropertiesView;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_CategoryPropertiesValidationView;

class org::allbinary::business::category::properties::CategoryPropertiesValidationView is org::allbinary::business::category::properties::CategoryPropertiesView does org::allbinary::logic::control::validate::ValidationInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CategoryPropertiesValidationView or org::allbinary::business::category::properties::CategoryPropertiesValidationView.jclinit; }

    method jclinit() {
        return if $jci_CategoryPropertiesValidationView;
        $jci_CategoryPropertiesValidationView = True;
        org::allbinary::business::category::properties::CategoryPropertiesView.jclinit;
    }

    method initFields_CategoryPropertiesValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CategoryPropertiesValidationView_1($categoryPropertiesInterface is copy) {
        self.jinit_CategoryPropertiesView_1($categoryPropertiesInterface);
        self.initFields_CategoryPropertiesValidationView();
        self;
    }
    method isValid_0() {
        return self.jf_categoryPropertiesInterface.isValid_0();
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.jf_categoryPropertiesInterface.validationInfo_0());
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN69086 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69086, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69086;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation info error', self, 'validationInfo()', $e);
            }
            return 'Error Validating Data';
                } else {
                    JR.throw($jcaughtN69086);
                }
            } }
        }
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
}


JR.register('org::allbinary::business::category::properties::CategoryPropertiesValidationView', org::allbinary::business::category::properties::CategoryPropertiesValidationView);

