# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_PrintLicenseInitInfo;
my $jsf_PrintLicenseInitInfo__PATH = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\";

class org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo is java::lang::Object {

    submethod TWEAK() { $jci_PrintLicenseInitInfo or org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo.jclinit; }

    method jclinit() {
        return if $jci_PrintLicenseInitInfo;
        $jci_PrintLicenseInitInfo = True;
    }
    method jsget_PATH() is rw { $jci_PrintLicenseInitInfo or org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo.jclinit; $jsf_PrintLicenseInitInfo__PATH }

    method initFields_PrintLicenseInitInfo() {
        self;
    }
    method jinit_PrintLicenseInitInfo_1($options is copy) {
        self.jinit_Object_0();
        self.initFields_PrintLicenseInitInfo();
        JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().setFilePath_1((JR.s($jsf_PrintLicenseInitInfo__PATH) ~ JR.s(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH)));
        self;
    }
    method getLicenseInitInfo_0() {
        my $licenseInitInfoUtil = JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0();
        if (JR.c('org::allbinary::logic::io::file::FileFactory').getInstance_0().isFile_1($licenseInitInfoUtil.getFilePath_0())) {
            return $licenseInitInfoUtil.read_0();
        } else {
            JR.c('java::lang::System').jsget_out.println_1((JR.s('No Licence File at: ') ~ JR.s($licenseInitInfoUtil.getFilePath_0())));
            return JR.c('org::allbinary::business::init::LicenseInitInfo').new.jinit_LicenseInitInfo_0();
        }
    }
    method printInitInfo_0() {
        {
            my $licenseInitInfo = self.getLicenseInitInfo_0();
            JR.c('java::lang::System').jsget_out.println_1((JR.s('License ID: ') ~ JR.s($licenseInitInfo.getLicenseId_0())));
            my $list = $licenseInitInfo.getServerList_0();
            my $size = $list.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                JR.c('java::lang::System').jsget_out.println_1((JR.s('Lic Serv: ') ~ JR.str($list.get_1($index))));
            }
            }
            CATCH { default {
                my $jcaughtN68306 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68306, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68306;
            JR.c('java::lang::System').jsget_out.print_1((JR.s('Error: ') ~ JR.str($e)));
            $e.printStackTrace_0();
                } else {
                    JR.throw($jcaughtN68306);
                }
            } }
        }
    }
    method main_1($args is copy) {
        $jci_PrintLicenseInitInfo or org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo.jclinit;
        my $initInfo = JR.c('org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo').new.jinit_PrintLicenseInitInfo_1($args);
        $initInfo.printInitInfo_0();
    }
}


JR.register('org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo', org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo);

