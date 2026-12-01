#include "Plugin.h"
#include "Measure.h"

using namespace std;

Measure::Measure(void* _rm) :
	rm(_rm),
	skin(RmGetSkin(_rm)),
	ctx(std::make_shared<WorkerContext>()) {}

Measure::~Measure() {}

void Measure::Initialize() {
	pluginRole = RmReadInt(rm, L"Role", 0);
	updateAction = RmReadString(rm, L"UpdateAction", L"", FALSE);
	outputFile = RmReadString(rm, L"OutputFile", L"", FALSE);
	thumbnailsFolder = RmReadString(rm, L"ThumbnailsFolder", L"", FALSE);
	//devicesVariable = RmReadString(rm, L"DevicesVariable", L"", FALSE);
	//variablesFile = RmReadString(rm, L"VariablesFile", L"", FALSE);

	// Copies for the worker threads (they must not read the Measure)
	ctx->outputFile = outputFile;
	ctx->thumbnailsFolder = thumbnailsFolder;
	std::wstring config = RmReplaceVariables(rm, L"#CURRENTCONFIG#");
	LPCWSTR name = RmGetMeasureName(rm);
	ctx->logSource = config + L" - [" + (name ? name : L"") + L"]";
}

void Measure::Execute(LPCWSTR bang) {
	RmExecute(skin, RmReplaceVariables(rm, bang));
}
