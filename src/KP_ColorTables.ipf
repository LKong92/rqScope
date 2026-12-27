#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3
#pragma DefaultTab={3,20,4}

Static Constant KP_EXPECTED_COLOR_TABLES = 47
Static StrConstant KP_COLOR_TABLE_FILE = "KP_NewColorTables.itx"

// Public entry point used by Kong_Igor_panel().
// It restores the color waves that were embedded in the old template experiment.
Function KP_EnsureNewColorTables()
	DFREF dfrSav = GetDataFolderDFR()
	NewDataFolder/O root:Packages
	NewDataFolder/O root:Packages:NewColortable
	SetDataFolder root:Packages:NewColortable

	if (KP_HaveNewColorTables())
		SetDataFolder dfrSav
		return 1
	endif

	// Prefer the active package to a stale copy in a different installation.
	String basePath = SpecialDirPath("Igor Pro User Files", 0, 0, 0) + "User Procedures:"
	String srcFile = FunctionPath("")
	Variable loaded = 0
	if (strlen(srcFile))
		loaded = KP_LoadNewColorTablesFrom(ParseFilePath(1,srcFile,":",1,0))
	endif
	if (!loaded)
		loaded = KP_LoadNewColorTablesFrom(basePath + "rqScope:")
	endif
	if (!loaded)
		loaded = KP_LoadNewColorTablesFrom(basePath + "KongPanel:")
	endif
	if (!loaded)
		loaded = KP_LoadNewColorTablesFrom(basePath + "src:")
	endif
	if (!loaded)
		loaded = KP_LoadNewColorTablesFrom(basePath)
	endif
	SetDataFolder dfrSav
	if (!loaded)
		DoAlert 0, "rqScope could not restore all 47 color tables. Keep KP_NewColorTables.itx beside KP_ColorTables.ipf in a single installation (rqScope, KongPanel or src)."
	endif
	return loaded
End

// Exact legacy keys in ITX order, including names used in saved experiments.
Static Function/S RQS_ColorKeys()
	String keys = "Cividis;dvg_bwr_20_95_c54;Inferno;Magma;Plasma;Viridis;"
	keys += "Biploar_matlab;Black_Body;Gwyddionnet;Gwy_warm;Gwy_warppmono;dvg_LKong1;"
	keys += "dvg_LKong2;dvg_LKong3;Cyclic_twilight;Cyclic_twilight_shifted;Cyclic_hsv;dvg_PiYG;"
	keys += "dvg_BrBG;dvg_PRGn;dvg_coolwarm;dvg_PuOr;dvg_RaYIGn;dvg_RdBu;"
	keys += "dvg_RdGy;dvg_RoYIBu;dvg_seismic;dvg_Spectral;CMRmap;cubehelix;"
	keys += "gist_earth;gist_ncar;gist_stern;gnuplot;gnuplot2;nipy_spectral;"
	keys += "Ocean;dvg_seamus;Cyclic_dvg_RWB;Cyclic_dvg_RWB_Strong;Cyclic_dvg_seismic;Nanonis_Black_body;"
	keys += "Modu_Ahbay;XLiu_gap;XLiu_G;XLiu_T;dvg_BCstrain;"
	return keys
End

Static Function KP_HaveNewColorTables()
	if (!DataFolderExists("root:Packages:NewColortable"))
		return 0
	endif
	String keys = RQS_ColorKeys()
	Variable i
	for (i=0; i<KP_EXPECTED_COLOR_TABLES; i+=1)
		String key = StringFromList(i,keys)
		if (!WaveExists(root:Packages:NewColortable:$key))
			return 0
		endif
	endfor
	return 1
End

Static Function KP_LoadNewColorTablesFrom(folderPath)
	String folderPath

	// LoadWave/T preserves the Igor Text wave definitions exported from template.pxp.
	NewPath/O/Q/Z KPNewColorTablePath, folderPath
	if (V_Flag != 0)
		return 0
	endif

	// Test that the destination file exists.
	GetFileFolderInfo/P=KPNewColorTablePath/Z/Q KP_COLOR_TABLE_FILE
	if (V_Flag != 0)
		return 0
	endif

	// Import into a private folder. A partial install must not reset custom waves.
	DFREF previous = GetDataFolderDFR()
	DFREF scratch = NewFreeDataFolder()
	SetDataFolder scratch
	try
		LoadWave/T/O/Q/P=KPNewColorTablePath KP_COLOR_TABLE_FILE; AbortOnRTE
	catch
		Variable loadError = GetRTError(1)
		SetDataFolder previous
		return 0
	endtry
	SetDataFolder previous
	String keys = RQS_ColorKeys()
	Variable i
	for (i=0; i<KP_EXPECTED_COLOR_TABLES; i+=1)
		String key = StringFromList(i,keys)
		if (!WaveExists(scratch:$key))
			return 0
		endif
	endfor
	for (i=0; i<KP_EXPECTED_COLOR_TABLES; i+=1)
		key = StringFromList(i,keys)
		if (!WaveExists(root:Packages:NewColortable:$key))
			WAVE palette = scratch:$key
			Duplicate palette,root:Packages:NewColortable:$key
		endif
	endfor
	return KP_HaveNewColorTables()
End
