# Generated Code Do Not Modify
# package org.allbinary.business.installer
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitializeCloud;
my $jsf_InitializeCloud__CLOUD = 'cloud/';
my $jsf_InitializeCloud__CLOUD_UPDATE = 'cloudupdate/';

class org::allbinary::business::installer::InitializeCloud is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InitializeCloud or org::allbinary::business::installer::InitializeCloud.jclinit; }

    method jclinit() {
        return if $jci_InitializeCloud;
        $jci_InitializeCloud = True;
    }
    method jsget_CLOUD() is rw { $jci_InitializeCloud or org::allbinary::business::installer::InitializeCloud.jclinit; $jsf_InitializeCloud__CLOUD }
    method jsget_CLOUD_UPDATE() is rw { $jci_InitializeCloud or org::allbinary::business::installer::InitializeCloud.jclinit; $jsf_InitializeCloud__CLOUD_UPDATE }

    method initFields_InitializeCloud() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InitializeCloud_0() {
        self.jinit_Object_0();
        self.initFields_InitializeCloud();
        self;
    }
    method initialize_5($cloud is copy, $overwriteNewer is copy, $overwriteAll is copy, $current is copy, $total is copy) {
        {
            if (JR.c('org::allbinary::logic::io::AbIOSystem').getInstance_0().isType_1('com.vobject.appengine.java.io')) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
                $stringBuffer.append_1($cloud);
                $stringBuffer.append_1(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_DATA_PATH);
                my $path = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
                my $realPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
                my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($path);
                my $fileBasicArrayList = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0().search_2($file, True);
                my $size = $fileBasicArrayList.size_0();
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1('Searched: ');
                $stringBuffer.append_1($path.toFileSystemString_0());
                $stringBuffer.append_1(' BasicArrayList: ');
                $stringBuffer.appendint_1($size);
                my $portion = JR.i32(JR.idiv($size, $total) + 1);
                my $start = JR.i32($portion * $current);
                my $end = JR.i32($start + $portion);
                if (($end > $size)) {
                    $end = $size;
                }
                $stringBuffer.append_1(' Section: ');
                $stringBuffer.appendint_1($start);
                $stringBuffer.append_1(' - ');
                $stringBuffer.appendint_1($end);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'initialize()');
                my $nextFile = Any;
                {
                    my $index = $start;
                    loop (; ($index < $end); JR.inc('INT', $index, 1)) {
                    $nextFile = $fileBasicArrayList.get_1($index);
                    if ($nextFile.isDirectory_0()) {
                    } else {
                        JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0().copyToCloud_6($nextFile, $path, $realPath, $cloud, $overwriteNewer, $overwriteAll);
                    }
                }
                }
                $!jf_logUtil.putF_3('Copied Files To Cloud', self, 'initialize()');
            }
            return True;
            CATCH { default {
                my $jcaughtN70313 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70313, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70313;
            $!jf_logUtil.put_4('Unable to copy installer files into cloud', self, 'initialize()', $e);
            return False;
                } else {
                    JR.throw($jcaughtN70313);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::installer::InitializeCloud', org::allbinary::business::installer::InitializeCloud);

