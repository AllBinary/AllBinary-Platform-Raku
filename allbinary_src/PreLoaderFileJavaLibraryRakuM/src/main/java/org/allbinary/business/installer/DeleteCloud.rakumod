# Generated Code Do Not Modify
# package org.allbinary.business.installer
use v6.d;
need JR;
need java::lang::Object;
my $jci_DeleteCloud;

class org::allbinary::business::installer::DeleteCloud is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_DeleteCloud or org::allbinary::business::installer::DeleteCloud.jclinit; }

    method jclinit() {
        return if $jci_DeleteCloud;
        $jci_DeleteCloud = True;
    }

    method initFields_DeleteCloud() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_DeleteCloud_0() {
        self.jinit_Object_0();
        self.initFields_DeleteCloud();
        self;
    }
    method delete_3($prePath is copy, $current is copy, $total is copy) {
        {
            if (JR.c('org::allbinary::logic::io::AbIOSystem').getInstance_0().isType_1('com.vobject.appengine.java.io')) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
                $stringBuffer.append_1($prePath);
                my $path = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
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
                    {
                        if (($nextFile.getPath_0().indexOf_1(JR.c('org::allbinary::logic::communication::http::file::upload::FileUploadData').getInstance_0().jf_FILE) < 0)) {
                            $nextFile.delete_0();
                        }
                        CATCH { default {
                            my $jcaughtN70349 = JR.caught($_);
                            if (JR.instanceOf($jcaughtN70349, JR.c('java::lang::Exception'))) {
                                my $e = $jcaughtN70349;
                            } else {
                                JR.throw($jcaughtN70349);
                            }
                        } }
                    }
                }
                }
                $!jf_logUtil.putF_3('Deleted Files From Cloud', self, 'initialize()');
            }
            return True;
            CATCH { default {
                my $jcaughtN69299 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69299, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69299;
            $!jf_logUtil.put_4('Unable to copy installer files into cloud', self, 'initialize()', $e);
            return False;
                } else {
                    JR.throw($jcaughtN69299);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::installer::DeleteCloud', org::allbinary::business::installer::DeleteCloud);

