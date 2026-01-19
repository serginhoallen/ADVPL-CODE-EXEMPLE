unit VCapStrings;

interface

uses VCap;

const
  DialogTitles: array [TCaptureDialog] of string = (
    'Video Format',	        // VFORMAT,
    'Video Source',	        // VSOURCE,
    'Video Display',	        // VDISPLAY,
    'Video Capture Filter',	// VCAPTURE,
    'Video Crossbar',           // VCROSSBAR,
    'TV Tuner',	                // TVTUNER,
    'Audio Capture Filter',	// ACAPTURE,
    'Audio Crossbar',           // ACROSSBAR,
    'TV Audio',	                // TVAUDIO,
    'Video Capture Pin',	// VCAPTURE_PIN,
    'Video Preview Pin',	// VPREVIEW_PIN,
    'Audio Capture Pin',        // ACAPTURE_PIN
    'Video Compressor',	        // VCOMPRESSOR,
    'Audio Compressor'	        // ACOMPRESSOR,
  );

resourcestring
{
  rsDShowCapture = 'DirectShow - Захват';
  rsGraphCantPreview = 'Этот граф не имеет возможности просмотра!';
  rsCantRenderCC = 'Не могу обработать closed captioning!';
  rsGraphCantBePreviewedProperly = 'Этот граф нельзя просмотреть должным образом!';
  rsCantSetPreviewFrameRate = '%x: Не могу установить частоту кадров для просмотра!';
  rsSetMasterStreamFailed = 'Ошибка SetMasterStream!';
  rsCantSetCaptureFile = 'Не могу установить выходной файл!';
  rsCantRenderVCaptureStream = 'Не могу вывести поток видеозахвата!';
  rsCantRenderPreviewStream = 'Не могу вывести поток просмотра!';
  rsCantRenderACaptureStream = 'Не могу вывести поток аудиозахвата!';
  rsCantRenderAPreviewStream = 'Не могу вывести поток аудио!';
  rsThisGraphCantPreview = 'Этот граф не имеет возможности просмотра!';
  rsCantSetCaptureFrameRate = 'Не могу установить частоту кадров для захвата!';
  rsCantMakeGraphBuilder = 'Не могу инициализировать построитель графов. Возможно не установлен DirectShow!';
  rsCantCreateVCaptureFilter = 'Ошибка %x.'#13#10'Не могу создать фильтр видеозахвата - возможно нет устройств видеозахвата!';
  rsCantMakeGraph = 'Не могу инициализировать граф. Возможно не установлен DirectShow!';
  rsCantSetFilterGraph = 'Не могу присвоить граф построителю!';
  rsCantAddVFilterToGraph = 'Ошибка %x: Не могу добавить фильтр видеозахвата в граф!';
  rsCantFindVStreamConfig = 'Ошибка %x: Не могу найти VCapture:IAMStreamConfig!';
  rsCantMakeACapFilter = 'Не могу создать фильтр аудиозахвата!';
  rsCantAddAFilterToGraph = 'Ошибка %x: Не могу добавить фильтр аудиозахвата в граф!';
  rsCantFindAStreamConfig = 'Не могу найти ACapture:IAMStreamConfig';
  rsCantRunPreviewGraph = 'Ошибка %x: Не могу запустить граф просмотра!';
  rsCantStopPreviewGraph = 'Ошибка %x: Не могу остановить граф просмотра!';
  rsCantGetMediaControl = 'Ошибка %x: Не могу получить IMediaControl';
  rsCantRunGraph = 'Ошибка %x: Не могу запустить граф!';
  rsStartCapture = 'Начинаем захват!';
  rsCantStopGraph = 'Ошибка %x: Не удалось остановить граф!';
  rsEmptyFileName = 'Необходимо указать файл куда будет производиться захват!';
  rsFailedToAllocFileSize = 'Не удалось создать файл требуемого размера! Диск полон?';
  rsCantInstallSampleGrabber = 'Не удалось установить SampleGrabber. Возможно используется неверная глубина цвета?';
  rsCantAddVCompFilter = 'Не удалось добавить видео компрессор!';
  rsCantAddACompFilter = 'Не удалось добавить аудио компрессор!';
  rsCantAddDVSplitter = 'Не удалось добавить DV Splitter!';
  rsCantAddDVDecoder = 'Не удалось добавить DV Decoder!';
  rsCantAddSmartTee = 'Не удалось добавить SmartTee!';
  rsCantAddInfTee = 'Не удалось добавить InfiniteTee!';
}
  rsDShowCapture = 'DirectShow - Capture';
  rsCantRenderCC = 'Cannot render closed captioning!';
  rsCantSetPreviewFrameRate = '%x: can''t set preview frame rate!';
  rsSetMasterStreamFailed = 'SetMasterStream failed!';
  rsCantSetCaptureFile = 'Can''t set capture file!';
  rsCantRenderVCaptureStream = 'Can''t render video capture stream!';
  rsCantRenderPreviewStream = 'Can''t render preview stream!';
  rsCantRenderACaptureStream = 'Can''t render audio capture stream!';
  rsCantRenderAPreviewStream = 'Can''t render audio preview stream!';
  rsThisGraphCantPreview = 'This graph cannot preview!';
  rsCantSetCaptureFrameRate = 'Cannot set frame rate for capture!';
  rsCantMakeGraphBuilder = 'Can''t init graph builder. Probably DirectShow is not installed!';
  rsCantCreateVCaptureFilter = 'Error %x.'#13#10'Can''t create video capture filter - propably you havn''t video capture device!';
  rsCantMakeGraph = 'Can''t init graph. Probably DirectShow is not installed!';
  rsCantSetFilterGraph = 'Can''t set filter graph!';
  rsCantAddVFilterToGraph = 'Error %x: Can''t add video capture filter into graph!';
  rsCantFindVStreamConfig = 'Error %x: Can''t find VCapture:IAMStreamConfig!';
  rsCantMakeACapFilter = 'Can''t create audio capture filter!';
  rsCantAddAFilterToGraph = 'Error %x: Can''t add audio capture filter into graph!';
  rsCantFindAStreamConfig = 'Can''t find ACapture:IAMStreamConfig!';
  rsCantRunPreviewGraph = 'Error %x: Cannot run preview graph!';
  rsCantStopPreviewGraph = 'Error %x: Cannot stop preview graph!';
  rsCantGetMediaControl = 'Error %x: Can''t get IMediaControl!';
  rsCantRunGraph = 'Error %x: Cannot run graph!';
  rsStartCapture = 'Starting capture!';
  rsCantStopGraph = 'Error %x: Cannot stop graph!';
  rsEmptyFileName = 'Capture filename required!';
  rsFailedToAllocFileSize = 'Can''t allocate space for capture file! Disk full?';
  rsCantInstallSampleGrabber = 'Can''t install SampleGrabber. Probably wrong color depth used?';
  rsCantAddVCompFilter = 'Can''t add video compression';
  rsCantAddACompFilter = 'Can''t add audio compression';
  rsCantAddDVSplitter = 'Can''t add DV Splitter';
  rsCantAddDVDecoder = 'Can''t add DV Decoder';
  rsCantAddSmartTee = 'Can''t add SmartTee';
  rsCantAddInfTee = 'Can''t add InfiniteTee';

implementation

end.
