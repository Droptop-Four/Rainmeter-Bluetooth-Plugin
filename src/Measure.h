#pragma once
#include <atomic>
#include <memory>
#include <string>
#include <Windows.h>

using namespace std;

/**
 * State that background worker threads are allowed to touch.
 *
 * Workers hold a shared_ptr to it, so it outlives the Measure when Rainmeter
 * finalizes the measure (skin refresh/unload) while a worker is still running.
 * It deliberately has no rm/skin pointer: those die with the measure, so
 * workers log through workerLog() (RmLog with a null rm plus logSource) and
 * never call RmExecute.
 */
struct WorkerContext {
	std::wstring logSource;		   // "Config - [MeasureName]", resolved on the main thread in Initialize
	std::wstring outputFile;	   // copy of the OutputFile option
	std::wstring thumbnailsFolder; // copy of the ThumbnailsFolder option
	std::atomic<bool> cancelled{ false }; // set by Finalize: skip side effects, stop early
};

class Measure {
public:
	void* rm;
	void* skin;

	int pluginRole;
	std::wstring updateAction;
	std::wstring outputFile;
	std::wstring thumbnailsFolder;
	//std::wstring devicesVariable;
	//std::wstring variablesFile;

	std::shared_ptr<WorkerContext> ctx;

	// Buffers returned to Rainmeter by the section-variable functions.
	// Only the main thread writes them, so the returned pointer stays valid
	// until the next call on this measure.
	std::wstring devicesBuffer;
	std::wstring statusBuffer;

	Measure(void* _rm);
	~Measure();

	void Initialize();
	void Execute(LPCWSTR bang);
};
