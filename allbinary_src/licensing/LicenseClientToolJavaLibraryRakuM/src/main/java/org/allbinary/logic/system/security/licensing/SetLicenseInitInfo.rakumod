# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_SetLicenseInitInfo;
my $jsf_SetLicenseInitInfo__stdinput = Any;

class org::allbinary::logic::system::security::licensing::SetLicenseInitInfo is java::lang::Object {
    has $.jf_vector is rw = Any;

    submethod TWEAK() { $jci_SetLicenseInitInfo or org::allbinary::logic::system::security::licensing::SetLicenseInitInfo.jclinit; }

    method jclinit() {
        return if $jci_SetLicenseInitInfo;
        $jci_SetLicenseInitInfo = True;
        $jsf_SetLicenseInitInfo__stdinput = JR.c('java::io::BufferedReader').new.jinit_BufferedReader_1(JR.c('java::io::InputStreamReader').new.jinit_InputStreamReader_1(JR.c('java::lang::System').jsget_in));
    }
    method jsget_stdinput() is rw { $jci_SetLicenseInitInfo or org::allbinary::logic::system::security::licensing::SetLicenseInitInfo.jclinit; $jsf_SetLicenseInitInfo__stdinput }

    method initFields_SetLicenseInitInfo() {
        $!jf_vector = JR.c('org::allbinary::logic::system::security::licensing::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_SetLicenseInitInfo_1($options is copy) {
        self.jinit_Object_0();
        self.initFields_SetLicenseInitInfo();
        JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().setFilePath_1((JR.s(JR.c('org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo').jsget_PATH) ~ JR.s(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH)));
        {
            my $index = 1;
            loop (; ($index < $options.elems); JR.inc('INT', $index, 1)) {
            $!jf_vector.add_1($options[$index]);
        }
        }
        self;
    }
    method getLicenseInitInfo_0() {
        my $licenseInitInfoUtil = JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0();
        if (JR.c('org::allbinary::logic::io::file::FileFactory').getInstance_0().isFile_1($licenseInitInfoUtil.jf_INITFILENAME)) {
            return $licenseInitInfoUtil.read_0();
        } else {
            return JR.c('org::allbinary::business::init::LicenseInitInfo').new.jinit_LicenseInitInfo_0();
        }
    }
    method createNewLicenseInitInfo_1($licenceServerVector is copy) {
        {
            if ((!($licenceServerVector).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('null BasicArrayList Passed - Just Make Empty if you want'));
            }
            my $licenseInitInfo = self.getLicenseInitInfo_0();
            JR.c('java::lang::System').jsget_out.println_1('License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php');
            $licenseInitInfo.clearServers_0();
            my $file = JR.c('java::io::File').new.jinit_File_1((JR.s(JR.c('org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo').jsget_PATH) ~ JR.s('licenseservers.txt')));
            my $reader = JR.c('java::io::FileReader').new.jinit_FileReader_1($file);
            my $lineNumberReader = JR.c('java::io::LineNumberReader').new.jinit_LineNumberReader_1($reader);
            while ($lineNumberReader.ready_0()) {
                $licenseInitInfo.addServer_1($lineNumberReader.readLine_0());
            }
            JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().write_1($licenseInitInfo);
            JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().read_0();
            CATCH { default {
                my $jcaughtN69157 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69157, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69157;
            JR.c('java::lang::System').jsget_out.print_1((JR.s('Error: ') ~ JR.str($e)));
            $e.printStackTrace_0();
                } else {
                    JR.throw($jcaughtN69157);
                }
            } }
        }
    }
    method main_1($args is copy) {
        $jci_SetLicenseInitInfo or org::allbinary::logic::system::security::licensing::SetLicenseInitInfo.jclinit;
        my $initInfo = JR.c('org::allbinary::logic::system::security::licensing::SetLicenseInitInfo').new.jinit_SetLicenseInitInfo_1($args);
        $initInfo.createNewLicenseInitInfo_1(JR.c('org::allbinary::logic::system::security::licensing::BasicArrayListD').new.jinit_BasicArrayListD_0());
    }
}


JR.register('org::allbinary::logic::system::security::licensing::SetLicenseInitInfo', org::allbinary::logic::system::security::licensing::SetLicenseInitInfo);

