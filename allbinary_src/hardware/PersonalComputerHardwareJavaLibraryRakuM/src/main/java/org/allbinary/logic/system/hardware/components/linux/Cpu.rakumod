# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::CpuInterface;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
my $jci_Cpu;

class org::allbinary::logic::system::hardware::components::linux::Cpu is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::CpuInterface does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_CPUFILE is rw = Any;
    has $.jf_cpuHashMap is rw = Any;

    submethod TWEAK() { $jci_Cpu or org::allbinary::logic::system::hardware::components::linux::Cpu.jclinit; }

    method jclinit() {
        return if $jci_Cpu;
        $jci_Cpu = True;
    }

    method initFields_Cpu() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_CPUFILE = '/proc/cpuinfo';
        self;
    }
    method jinit_Cpu_1($filePath is copy) {
        self.jinit_Object_0();
        self.initFields_Cpu();
        self.init_1($filePath);
        self;
    }
    method jinit_Cpu_0() {
        self.jinit_Object_0();
        self.initFields_Cpu();
        self.init_1($!jf_CPUFILE);
        self;
    }
    method init_1($filePath is copy) {
        my $lineNumberReader = Any;
        {
            self.init_2($lineNumberReader, $filePath);
            CATCH { default {
                my $jcaughtN89120 = JR.caught($_);
                if (JR.instanceOf($jcaughtN89120, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN89120;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OS)) {
                $!jf_logUtil.put_4(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Cpu Data: ').append_1(self.toString_0()).toString_0(), self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN89120);
                }
            } }
        }
    }
    method init_2($lineNumberReader is copy, $filePath is copy) {
        {
            LEAVE {
            if ((($lineNumberReader).defined)) {
                $lineNumberReader.close_0();
            }; Nil; }
            my $fileReader = JR.c('java::io::FileReader').new.jinit_FileReader_1($filePath);
            $lineNumberReader = JR.c('java::io::LineNumberReader').new.jinit_LineNumberReader_1($fileReader);
            $!jf_cpuHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            if ((!($lineNumberReader).defined)) {
                my $fileVector = JR.c('org::allbinary::logic::io::file::directory::SubDirectory').getInstance_0().search_2($filePath, JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1(JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0().jf_PATH_START));
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_OS)) {
                    $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Cpu File BasicArrayList Size: ').appendint_1($fileVector.size_0()).toString_0(), self, $!jf_commonStrings.jf_CONSTRUCTOR);
                }
                if ((!$fileVector.isEmpty_0())) {
                    my $file = $fileVector.get_1(0);
                    $lineNumberReader = JR.c('java::io::LineNumberReader').new.jinit_LineNumberReader_1(JR.c('java::io::FileReader').new.jinit_FileReader_1($file.getPath_0()));
                }
            }
            if ((($lineNumberReader).defined)) {
                my $nextLine = $lineNumberReader.readLine_0();
                while ((($nextLine).defined)) {
                    my $index = $nextLine.indexOf_1(58);
                    if (($index >= 0)) {
                        my $key = $nextLine.substring_2(0, $index);
                        my $valueIndex = JR.i32($index + 1);
                        my $value = $nextLine.substring_2($valueIndex, $nextLine.length_0());
                        if (($key.indexOf_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_PROCESSOR.toString_0()) >= 0)) {
                            $!jf_cpuHashMap.put_2(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_PROCESSOR, $value);
                        }
                        if (($key.indexOf_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_VENDORID.toString_0()) >= 0)) {
                            $!jf_cpuHashMap.put_2(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_VENDORID, $value);
                        }
                        if (($key.indexOf_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CPUFAMILY.toString_0()) >= 0)) {
                            $!jf_cpuHashMap.put_2(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CPUFAMILY, $value);
                        }
                        if (($key.indexOf_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_MODEL.toString_0()) >= 0)) {
                            $!jf_cpuHashMap.put_2(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_MODEL, $value);
                        }
                        if (($key.indexOf_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_MODELNAME.toString_0()) >= 0)) {
                            $!jf_cpuHashMap.put_2(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_MODELNAME, $value);
                        }
                        if (($key.indexOf_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_STEPPING.toString_0()) >= 0)) {
                            $!jf_cpuHashMap.put_2(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_STEPPING, $value);
                        }
                        if (($key.indexOf_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CPUMHZ.toString_0()) >= 0)) {
                            $!jf_cpuHashMap.put_2(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CPUMHZ, $value);
                        }
                        if (($key.indexOf_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CACHESIZE.toString_0()) >= 0)) {
                            $!jf_cpuHashMap.put_2(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CACHESIZE, $value);
                        }
                    }
                    $nextLine = $lineNumberReader.readLine_0();
                }
            }
        }
    }
    method getProcessor_0() {
        return $!jf_cpuHashMap.get_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_PROCESSOR);
    }
    method getVendorId_0() {
        return $!jf_cpuHashMap.get_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_VENDORID);
    }
    method getCpuFamily_0() {
        return $!jf_cpuHashMap.get_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CPUFAMILY);
    }
    method getModel_0() {
        return $!jf_cpuHashMap.get_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_MODEL);
    }
    method getModelName_0() {
        return $!jf_cpuHashMap.get_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_MODELNAME);
    }
    method getStepping_0() {
        return $!jf_cpuHashMap.get_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_STEPPING);
    }
    method getCpuSpeed_0() {
        return $!jf_cpuHashMap.get_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CPUMHZ);
    }
    method getCacheSize_0() {
        return $!jf_cpuHashMap.get_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CACHESIZE);
    }
    multi method compareTo_1($cpuInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::hardware::components::interfaces::CpuInterface')) }) {
        return True;
    }
    multi method compareTo_1($componentInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface')) }) {
        return True;
    }
    method toString_0() {
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringMaker.append_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_PROCESSOR.toString_0()).append_1($commonLabels.jf_COLON_SEP).append_1(self.getProcessor_0());
        $stringMaker.append_1($commonSeps.jf_NEW_LINE);
        $stringMaker.append_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_VENDORID.toString_0()).append_1($commonLabels.jf_COLON_SEP).append_1(self.getVendorId_0());
        $stringMaker.append_1($commonSeps.jf_NEW_LINE);
        $stringMaker.append_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CPUFAMILY.toString_0()).append_1($commonLabels.jf_COLON_SEP).append_1(self.getCpuFamily_0());
        $stringMaker.append_1($commonSeps.jf_NEW_LINE);
        $stringMaker.append_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_MODEL.toString_0()).append_1($commonLabels.jf_COLON_SEP).append_1(self.getModel_0());
        $stringMaker.append_1($commonSeps.jf_NEW_LINE);
        $stringMaker.append_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_MODELNAME.toString_0()).append_1($commonLabels.jf_COLON_SEP).append_1(self.getModelName_0());
        $stringMaker.append_1($commonSeps.jf_NEW_LINE);
        $stringMaker.append_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_STEPPING.toString_0()).append_1($commonLabels.jf_COLON_SEP).append_1(self.getStepping_0());
        $stringMaker.append_1($commonSeps.jf_NEW_LINE);
        $stringMaker.append_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CPUMHZ.toString_0()).append_1($commonLabels.jf_COLON_SEP).append_1(self.getCpuSpeed_0());
        $stringMaker.append_1($commonSeps.jf_NEW_LINE);
        $stringMaker.append_1(JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').jsget_CACHESIZE.toString_0()).append_1($commonLabels.jf_COLON_SEP).append_1(self.getCacheSize_0());
        return $stringMaker.toString_0();
    }
}


JR.register('org::allbinary::logic::system::hardware::components::linux::Cpu', org::allbinary::logic::system::hardware::components::linux::Cpu);

