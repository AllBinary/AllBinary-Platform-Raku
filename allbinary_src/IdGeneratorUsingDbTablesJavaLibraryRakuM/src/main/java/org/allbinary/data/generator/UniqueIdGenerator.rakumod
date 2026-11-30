# Generated Code Do Not Modify
# package org.allbinary.data.generator
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::generator::IdGeneratorInterface;
my $jci_UniqueIdGenerator;
my $jsf_UniqueIdGenerator__EXT = '.unq';

class org::allbinary::data::generator::UniqueIdGenerator is java::lang::Object does org::allbinary::data::generator::IdGeneratorInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_idGeneratorEntity is rw = Any;
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_UniqueIdGenerator or org::allbinary::data::generator::UniqueIdGenerator.jclinit; }

    method jclinit() {
        return if $jci_UniqueIdGenerator;
        $jci_UniqueIdGenerator = True;
    }
    method jsget_EXT() is rw { $jci_UniqueIdGenerator or org::allbinary::data::generator::UniqueIdGenerator.jclinit; $jsf_UniqueIdGenerator__EXT }

    method initFields_UniqueIdGenerator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UniqueIdGenerator_0() {
        self.jinit_Object_0();
        self.initFields_UniqueIdGenerator();
        $!jf_idGeneratorEntity = JR.c('org::allbinary::data::tables::generator::IdGeneratorEntityFactory').getInstance_0();
        self;
    }
    method initialize_1($value is copy) {
        {
            my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $vector.add_1($!jf_name);
            $vector.add_1(JR.c('java::lang::Long').valueOf_1($value).toString_0());
            $!jf_idGeneratorEntity.insert_1($vector);
            CATCH { default {
                my $jcaughtN73230 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73230, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73230;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_IDLOGGING)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'initialize', $e);
            }
                } else {
                    JR.throw($jcaughtN73230);
                }
            } }
        }
    }
    method setFile_2($filePathName is copy, $name is copy) {
        $!jf_name = $name;
    }
    method getNext_0() {
        {
            my $idLong = $!jf_idGeneratorEntity.get_1($!jf_name);
            my $newValue = JR.c('java::lang::Long').valueOf_1(JR.i64($idLong.longValue_0() + 1));
            $!jf_idGeneratorEntity.update_2($!jf_name, $newValue);
            return $idLong.toString_0();
            CATCH { default {
                my $jcaughtN73752 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73752, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73752;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_IDLOGGING)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getNext', $e);
            }
            return 'Error';
                } else {
                    JR.throw($jcaughtN73752);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::generator::UniqueIdGenerator', org::allbinary::data::generator::UniqueIdGenerator);

