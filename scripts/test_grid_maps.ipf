#pragma rtGlobals=3

// Load with rqScope in a disposable experiment. Run rqScopeTestGridMaps().
// Each table gives the measured index of -V, or -1 for no exact partner.
Function rqScopeTestGridMaps()
	DFREF savedDF = GetDataFolderDFR()
	NewDataFolder/O/S root:rqScopeGridMapTest
	Make/FREE/D centered = {4,3,2,1,0}
	Make/FREE/D missingTail = {2,1,0,-1,-1}
	Make/FREE/D missingHead = {-1,-1,4,3,2}
	Make/FREE/D halfStep = {5,4,3,2,1,0}
	Make/FREE/D absent = {-1,-1,-1,-1,-1}
	Variable biasDim, passed=0
	for (biasDim=0; biasDim<3; biasDim+=1)
		passed += RqGridMapCase(biasDim,-0.2,0.1,centered)
		passed += RqGridMapCase(biasDim,-1,1,missingTail)
		passed += RqGridMapCase(biasDim,-3,1,missingHead)
		passed += RqGridMapCase(biasDim,3,-1,missingHead)
		passed += RqGridMapCase(biasDim,1,-1,missingTail)
		passed += RqGridMapCase(biasDim,0.25,-0.1,halfStep)
		passed += RqGridMapCase(biasDim,-1.25,1,absent)
		passed += RqGridMapCase(biasDim,1,1,absent)
	endfor
	Make/FREE/D segments = {-4,-2,-1,0,1,4}
	Make/FREE/D segmentedPairs = {5,-1,4,3,2,0}
	passed += RqGridMapCase(2,0,1,segmentedPairs,biasLabels=segments)
	SetDataFolder savedDF
	Printf "rqScope grid maps %d/25 cases passed\r", passed
	return passed==25
End

Static Function RqGridMapAxes(w,refWave,dataUnit)
	Wave w,refWave
	String dataUnit
	Variable dim
	for (dim=0; dim<3; dim+=1)
		if (DimSize(w,dim)!=DimSize(refWave,dim) || DimOffset(w,dim)!=DimOffset(refWave,dim) || DimDelta(w,dim)!=DimDelta(refWave,dim) || CmpStr(WaveUnits(w,dim),WaveUnits(refWave,dim)))
			return 0
		endif
	endfor
	for (dim=0; dim<DimSize(refWave,2); dim+=1)
		if (CmpStr(GetDimLabel(w,2,dim),GetDimLabel(refWave,2,dim)))
			return 0
		endif
	endfor
	return WaveDims(w)==3 && !CmpStr(WaveUnits(w,-1),dataUnit)
End

Static Function RqGridMapValue(actual,wanted)
	Variable actual,wanted
	if (numtype(wanted)==2)
		return numtype(actual)==2
	endif
	if (wanted==0 || wanted==1)
		return actual==wanted
	endif
	return !numtype(actual) && abs(actual-wanted)<=1e-6*abs(wanted)
End

Static Function RqGridMapCase(biasDim,vStart,vStep,partners,[biasLabels])
	Variable biasDim,vStart,vStep
	Wave partners,biasLabels
	Variable idx
	Variable ne=numpnts(partners), nx=(biasDim==0 ? ne : 3), nz=(biasDim==2 ? ne : 2)
	Variable ny=(biasDim==1 ? ne : (biasDim==0 ? 3 : 2))
	Make/O/D/N=(nx,ny,nz) rqMapG
	Make/FREE/D/N=(ne) voltages = vStart+vStep*p
	SetScale/P x,2,0.25,"nm",rqMapG
	SetScale/P y,5,-0.5,"nm",rqMapG
	SetScale/P z,-4,0.75,"nm",rqMapG
	if (biasDim==0)
		SetScale/P x,vStart,vStep,"mV",rqMapG
	elseif (biasDim==1)
		SetScale/P y,vStart,vStep,"mV",rqMapG
	elseif (!ParamIsDefault(biasLabels))
		SetScale/P z,0,1,"",rqMapG
		voltages=biasLabels[p]
		for (idx=0; idx<ne; idx+=1)
			SetDimLabel 2,idx,$num2str(voltages[idx]),rqMapG
		endfor
	else
		SetScale/P z,vStart,vStep,"mV",rqMapG
	endif
	SetScale d,0,0,"nA",rqMapG
	Duplicate/O rqMapG,rqMapI
	Make/FREE/D/N=(nx,ny,nz) sampleID,pixelID
	sampleID = biasDim==0 ? p : (biasDim==1 ? q : r)
	pixelID = (biasDim==0 ? q : p)+3*(biasDim==2 ? q : r)
	rqMapG = 11+p+2*q+4*r
	rqMapI = (7+2*p+3*q+5*r)*(sampleID<2 ? -1 : 1)
	// Separate invalid G and I pixels at both -0.1 and zero bias.
	if (vStart==-0.2)
		rqMapG = ((sampleID==1 || sampleID==2) && pixelID<3) ? (pixelID==0 ? 0 : (pixelID==1 ? NaN : Inf)) : rqMapG
		rqMapI = ((sampleID==1 || sampleID==2) && pixelID>=3) ? (pixelID==3 ? 0 : (pixelID==4 ? NaN : Inf)) : rqMapI
	endif
	Duplicate/FREE rqMapG,refG
	Duplicate/FREE rqMapI,refI
	Variable runID,which,ix,iy,iz,opp,bias,gVal,iVal,gOpp,iOpp
	Make/FREE/D/N=4 firstCRC,wanted
	Make/FREE/T expectedUnits = {"","","nA","mV"}
	for (runID=0; runID<2; runID+=1)
		Z_R_Rhomap(rqMapG,rqMapI,biasDim)
		if (WaveCRC(0,rqMapG)!=WaveCRC(0,refG) || WaveCRC(0,rqMapI)!=WaveCRC(0,refI) || !RqGridMapAxes(rqMapG,refG,"nA") || !RqGridMapAxes(rqMapI,refI,"nA"))
			Print "Grid input changed",biasDim,vStart,vStep
			return 0
		endif
		for (which=0; which<4; which+=1)
			Wave/Z resultMap = $("rqMapG_"+StringFromList(which,"Z;R;Rho;L;")+"_map")
			if (!WaveExists(resultMap))
				Print "Missing grid map",which,biasDim,vStart,vStep
				return 0
			endif
			if (!RqGridMapAxes(resultMap,refG,expectedUnits[which]))
				Print "Wrong grid scale or units",NameOfWave(resultMap),biasDim,vStart,vStep
				return 0
			endif
			if (runID==1 && WaveCRC(0,resultMap)!=firstCRC[which])
				Print "Grid map changed on repeat",NameOfWave(resultMap),biasDim,vStart,vStep
				return 0
			endif
			firstCRC[which] = WaveCRC(0,resultMap)
		endfor
	endfor
	Wave outZ=rqMapG_Z_map,outR=rqMapG_R_map,outRho=rqMapG_Rho_map,outL=rqMapG_L_map
	for (idx=0; idx<numpnts(refG); idx+=1)
		ix=mod(idx,nx)
		iy=mod(floor(idx/nx),ny)
		iz=floor(idx/(nx*ny))
		bias=voltages[sampleID[ix][iy][iz]]
		opp=partners[sampleID[ix][iy][iz]]
		gVal=refG[ix][iy][iz]
		iVal=refI[ix][iy][iz]
		wanted=NaN
		if (bias!=0 && !numtype(gVal) && !numtype(iVal) && iVal!=0)
			wanted[3]=bias*gVal/iVal
		endif
		if (opp>=0)
			gOpp=refG[biasDim==0 ? opp : ix][biasDim==1 ? opp : iy][biasDim==2 ? opp : iz]
			iOpp=refI[biasDim==0 ? opp : ix][biasDim==1 ? opp : iy][biasDim==2 ? opp : iz]
			if (!numtype(gVal) && !numtype(gOpp) && gOpp!=0)
				wanted[0]=gVal/gOpp
			endif
			if (!numtype(iVal) && !numtype(iOpp))
				wanted[1]=iOpp!=0 ? iVal/iOpp : NaN
				wanted[2]=iVal-iOpp
			endif
		endif
		if (!RqGridMapValue(outZ[ix][iy][iz],wanted[0]) || !RqGridMapValue(outR[ix][iy][iz],wanted[1]) || !RqGridMapValue(outRho[ix][iy][iz],wanted[2]) || !RqGridMapValue(outL[ix][iy][iz],wanted[3]))
			Print "Wrong grid value, bias dimension, start, step, x, y, z",biasDim,vStart,vStep,ix,iy,iz
			Print "Expected Z R rho L",wanted[0],wanted[1],wanted[2],wanted[3]
			Print "Actual Z R rho L",outZ[ix][iy][iz],outR[ix][iy][iz],outRho[ix][iy][iz],outL[ix][iy][iz]
			return 0
		endif
	endfor
	return 1
End
