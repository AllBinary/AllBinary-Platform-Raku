# Generated Code Do Not Modify
# package tags.transform.info
use v6.d;
need JR;
need java::lang::Object;
need tags::ModifyTag;
my $jci_TransformInfoTag;

class tags::transform::info::TransformInfoTag is tags::ModifyTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_objectFile is rw = Any;
    has $.jf_anyType is rw = Any;
    has $.jf_objectConfigFile is rw = Any;
    has $.jf_objectConfig is rw = Any;
    has $.jf_templateFile is rw = Any;
    has $.jf_template is rw = Any;
    has $.jf_dataFile is rw = Any;
    has $.jf_data is rw = Any;
    has $.jf_type is rw = Any;

    submethod TWEAK() { $jci_TransformInfoTag or tags::transform::info::TransformInfoTag.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoTag;
        $jci_TransformInfoTag = True;
        tags::ModifyTag.jclinit;
    }

    method initFields_TransformInfoTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TransformInfoTag_0() {
        self.jinit_ModifyTag_1(JR.c('taghelpers::transform::info::TransformInfoRequestHelperFactory').new.jinit_TransformInfoRequestHelperFactory_0());
        self.initFields_TransformInfoTag();
        self;
    }
    method jinit_TransformInfoTag_1($tagHelperFactoryInterface is copy) {
        self.jinit_ModifyTag_1($tagHelperFactoryInterface);
        self.initFields_TransformInfoTag();
        self;
    }
    method setName_1($value is copy) {
        $!jf_name = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME, $!jf_name);
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
    }
    method setObjectFile_1($value is copy) {
        $!jf_objectFile = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_OBJECTFILENAME, $!jf_objectFile);
    }
    method setObject_1($value is copy) {
        $!jf_anyType = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_OBJECT, $!jf_anyType);
    }
    method setTemplateFile_1($value is copy) {
        $!jf_templateFile = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_TEMPLATEFILENAME, $!jf_templateFile);
    }
    method setTemplate_1($value is copy) {
        $!jf_template = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_TEMPLATE, $!jf_template);
    }
    method setDataFile_1($value is copy) {
        $!jf_dataFile = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_DATAFILENAME, $!jf_dataFile);
    }
    method setData_1($value is copy) {
        $!jf_data = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_DATA, $!jf_data);
    }
    method setObjectConfigFile_1($value is copy) {
        $!jf_objectConfigFile = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_OBJECTCONFIGFILENAME, $!jf_objectConfigFile);
    }
    method setObjectConfig_1($value is copy) {
        $!jf_objectConfig = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_OBJECTCONFIG, $!jf_objectConfig);
    }
    method setType_1($value is copy) {
        $!jf_type = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::io::OutputTypeData').getInstance_0().jf_NAME, $!jf_type);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3((JR.s('TransformInfoTag type set: ') ~ JR.s($!jf_type)), self, 'setType');
        }
    }
    method getName_0() {
        return $!jf_name;
    }
    method getObjectFile_0() {
        return $!jf_objectFile;
    }
    method doStartTag_0() {
        {
            return self.tags::ModifyTag::doStartTag_0();
            CATCH { default {
                my $jcaughtN71290 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71290, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71290;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71290);
                }
            } }
        }
    }
}


JR.register('tags::transform::info::TransformInfoTag', tags::transform::info::TransformInfoTag);

