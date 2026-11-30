# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_SmallDelete;

class org::allbinary::logic::io::SmallDelete is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_fileName is rw = Any;
    has $.jf_string is rw = Any;

    submethod TWEAK() { $jci_SmallDelete or org::allbinary::logic::io::SmallDelete.jclinit; }

    method jclinit() {
        return if $jci_SmallDelete;
        $jci_SmallDelete = True;
    }

    method initFields_SmallDelete() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_SmallDelete_1($fileName is copy) {
        self.jinit_Object_0();
        self.initFields_SmallDelete();
        $!jf_fileName = $fileName;
        $!jf_string = JR.c('org::allbinary::logic::io::file::AbFileSystem').getInstance_0().readAsString_1($fileName);
        self;
    }
    method deleteAtStart_2($start is copy, $end is copy) {
        {
            my $beginIndex = 0;
            my $endIndex = 0;
            $beginIndex = $!jf_string.indexOf_1($start);
            $endIndex = $!jf_string.indexOf_1($end);
            if (((((($endIndex > $beginIndex) && ($beginIndex >= 0)) && ($endIndex >= 0)) && ($beginIndex < 10)) && ($endIndex < 525))) {
                my $text = $!jf_string.substring_2($endIndex, $!jf_string.length_0());
                my $idFile = JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1($!jf_fileName);
                my $idOutData = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($idFile);
                $idOutData.writeBytes_1($text);
                return True;
            }
            return False;
            CATCH { default {
                my $jcaughtN68986 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68986, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68986;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_IDLOGGING)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'deleteAtStart', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN68986);
                }
            } }
        }
    }
    method deleteBetween_3($start is copy, $end is copy, $newText is copy) {
        {
            my $beginIndex = 0;
            my $endIndex = 0;
            $beginIndex = $!jf_string.indexOf_1($start);
            $endIndex = $!jf_string.indexOf_1($end);
            if (((((($endIndex > $beginIndex) && ($beginIndex >= 0)) && ($endIndex >= 0)) && ($beginIndex < 50)) && ($endIndex < 425))) {
                my $newStart = $!jf_string.substring_2(0, $beginIndex);
                my $text = $!jf_string.substring_2(JR.i32($endIndex + $end.length_0()), $!jf_string.length_0());
                my $idFile = JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1($!jf_fileName);
                my $idOutData = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($idFile);
                $idOutData.writeBytes_1((JR.s((JR.s($newStart) ~ JR.s($newText))) ~ JR.s($text)));
                return True;
            }
            return False;
            CATCH { default {
                my $jcaughtN69711 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69711, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69711;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_IDLOGGING)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'deleteAtStart', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69711);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::io::SmallDelete', org::allbinary::logic::io::SmallDelete);

