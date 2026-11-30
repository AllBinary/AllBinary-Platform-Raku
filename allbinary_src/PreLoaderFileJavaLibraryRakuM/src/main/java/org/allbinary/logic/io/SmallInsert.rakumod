# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_SmallInsert;

class org::allbinary::logic::io::SmallInsert is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_fileName is rw = Any;
    has $.jf_string is rw = Any;

    submethod TWEAK() { $jci_SmallInsert or org::allbinary::logic::io::SmallInsert.jclinit; }

    method jclinit() {
        return if $jci_SmallInsert;
        $jci_SmallInsert = True;
    }

    method initFields_SmallInsert() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_SmallInsert_1($fileName is copy) {
        self.jinit_Object_0();
        self.initFields_SmallInsert();
        $!jf_fileName = $fileName;
        $!jf_string = JR.c('org::allbinary::logic::io::file::AbFileSystem').getInstance_0().readAsString_1($fileName);
        self;
    }
    method atBeginning_1($text is copy) {
        {
            my $idFile = JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1($!jf_fileName);
            my $idOutData = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($idFile);
            $idOutData.writeBytes_1((JR.s($text) ~ JR.s($!jf_string)));
            return True;
            CATCH { default {
                my $jcaughtN69210 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69210, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69210;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_IDLOGGING)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'insertAtBeginning', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69210);
                }
            } }
        }
    }
    method after_2($text is copy, $after is copy) {
        {
            my $index = $!jf_string.indexOf_1($after);
            if (($index < 0)) {
                JR.c('java::lang::System').jsget_out.println_1((JR.s((JR.s((JR.s('No such start: ') ~ JR.s($after))) ~ JR.s(' in: '))) ~ JR.s($!jf_string)));
                return False;
            }
            $index = JR.i32($index + $after.length_0());
            my $start = $!jf_string.substring_2(0, $index);
            my $end = $!jf_string.substring_2(JR.i32($index + 1), $!jf_string.length_0());
            my $idFile = JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1($!jf_fileName);
            my $idOutData = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($idFile);
            $idOutData.writeBytes_1((JR.s((JR.s($start) ~ JR.s($text))) ~ JR.s($end)));
            $idOutData.close_0();
            $idFile.close_0();
            return True;
            CATCH { default {
                my $jcaughtN69590 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69590, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69590;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_IDLOGGING)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'after', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69590);
                }
            } }
        }
    }
    method atEnd_1($text is copy) {
        {
            my $idFile = JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1($!jf_fileName);
            my $idOutData = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($idFile);
            $idOutData.writeBytes_1((JR.s($!jf_string) ~ JR.s($text)));
            return True;
            CATCH { default {
                my $jcaughtN70391 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70391, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70391;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_IDLOGGING)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'insertAtEnd', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70391);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::io::SmallInsert', org::allbinary::logic::io::SmallInsert);

