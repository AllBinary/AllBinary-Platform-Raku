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
    has $.jf_newFile is rw = Any;
    has $.jf_id is rw = 0;

    submethod TWEAK() { $jci_UniqueIdGenerator or org::allbinary::data::generator::UniqueIdGenerator.jclinit; }

    method jclinit() {
        return if $jci_UniqueIdGenerator;
        $jci_UniqueIdGenerator = True;
    }
    method jsget_EXT() is rw { $jci_UniqueIdGenerator or org::allbinary::data::generator::UniqueIdGenerator.jclinit; $jsf_UniqueIdGenerator__EXT }

    method initFields_UniqueIdGenerator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_id = 0;
        self;
    }
    method jinit_UniqueIdGenerator_0() {
        self.jinit_Object_0();
        self.initFields_UniqueIdGenerator();
        self;
    }
    method initialize_1($value is copy) {
        {
            $!jf_newFile.createNewFile_0();
            my $idData = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($!jf_newFile);
            $idData.writeLong_1($value);
            CATCH { default {
                my $jcaughtN72759 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72759, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72759;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_IDLOGGING)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'initialize', $e);
            }
                } else {
                    JR.throw($jcaughtN72759);
                }
            } }
        }
    }
    method setFile_2($filePathName is copy, $name is copy) {
        $!jf_newFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($filePathName);
    }
    method getNext_0() {
        my $idData = Any;
        my $idOutData = Any;
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($idData);
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($idOutData);; Nil; }
            my $idFile = JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($!jf_newFile);
            $idData = JR.c('org::allbinary::logic::io::AbDataInputStream').new.jinit_AbDataInputStream_1($idFile);
            $!jf_id = $idData.readLong_0();
            my $idOutFile = JR.c('org::allbinary::logic::io::AbFileOutputStream').createFromAbFile_1($!jf_newFile);
            $idOutData = JR.c('org::allbinary::logic::io::AbDataOutputStream').new.jinit_AbDataOutputStream_1($idOutFile);
            $idOutData.writeLong_1(JR.i64($!jf_id + 1));
            my $idLong = $!jf_id;
            return $idLong.toString_0();
            CATCH { default {
                my $jcaughtN73346 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73346, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73346;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_IDLOGGING)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getNext', $e);
            }
            return 'Error';
                } else {
                    JR.throw($jcaughtN73346);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::generator::UniqueIdGenerator', org::allbinary::data::generator::UniqueIdGenerator);

