# Generated Code Do Not Modify
# package org.allbinary.data.tables.generator
use v6.d;
need JR;
need java::lang::Object;
my $jci_IdGeneratorEntityFactory;

class org::allbinary::data::tables::generator::IdGeneratorEntityFactory is java::lang::Object {

    submethod TWEAK() { $jci_IdGeneratorEntityFactory or org::allbinary::data::tables::generator::IdGeneratorEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_IdGeneratorEntityFactory;
        $jci_IdGeneratorEntityFactory = True;
    }

    method initFields_IdGeneratorEntityFactory() {
        self;
    }
    method jinit_IdGeneratorEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_IdGeneratorEntityFactory();
        self;
    }
    method getInstance_0() {
        $jci_IdGeneratorEntityFactory or org::allbinary::data::tables::generator::IdGeneratorEntityFactory.jclinit;
        {
            return JR.c('org::allbinary::data::tables::generator::IdGeneratorEntity').new.jinit_IdGeneratorEntity_0();
            CATCH { default {
                my $jcaughtN70355 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70355, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70355;
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $logUtil.put_4($commonStrings.jf_EXCEPTION, 'ServerLicenseRequestEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            return Any;
                } else {
                    JR.throw($jcaughtN70355);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::generator::IdGeneratorEntityFactory', org::allbinary::data::tables::generator::IdGeneratorEntityFactory);

