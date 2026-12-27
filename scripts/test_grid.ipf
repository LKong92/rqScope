#pragma rtGlobals=3
// Report the actual returned wave references, in order, and the error status.
Function/S RqGridReadTest(inputPath)
	String inputPath
	Variable i
	Wave/WAVE/Z refs = KP_LoadNanonisData(inputPath)
	Variable er = GetRTError(1)
	String result = "rte=" + num2str(er) + " keys=" + num2str(GetKeyState(1))
	if (!WaveExists(refs))
		return result + " null"
	endif
	result += " count=" + num2str(numpnts(refs)) + " refs="
	for (i = 0; i < numpnts(refs); i += 1)
		Wave/Z item = refs[i]
		if (!WaveExists(item))
			return result + "NULL;"
		endif
		result += NameOfWave(item) + ";"
	endfor
	result += " cwd=" + GetDataFolder(1)
	return result
End
