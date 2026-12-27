#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3

// Load rqScope and this procedure in an empty disposable Igor experiment.
// Run rqScopeTestLF(). Test waves remain in root:rqScopeLFTest for inspection.
Function rqScopeTestLF()
	DFREF savedDF = GetDataFolderDFR()
	NewDataFolder/O/S root:rqScopeLFTest

	// A four-pixel lattice with a known sinusoidal transverse shift.
	Variable kLat=2*pi, fac, i, j, idx, axisID
	Variable ideal, rawSum=0, fixedSum=0, delta, edge
	Make/O/D/N=(64,64) rqLat
	SetScale/P x,0,0.25,"nm",rqLat
	SetScale/P y,0,0.25,"nm",rqLat
	rqLat = cos(kLat*(x-0.076*sin(kLat*y/8))) + cos(kLat*y)
	for (fac=1; fac<=2; fac+=1)
		LF("rqLat",kLat,0,0,kLat,4.8,1,1,fac)
		Wave LF_rqLat, xx_rqLat, yy_rqLat, rqLat_ux, rqLat_uy
		for (axisID=0; axisID<2; axisID+=1)
			edge = DimOffset(LF_rqLat,axisID)+(64*fac-1)*DimDelta(LF_rqLat,axisID)
			delta = abs(DimOffset(LF_rqLat,axisID)) + abs(edge-63*0.25)
			if (DimSize(LF_rqLat,axisID)!=64*fac || numtype(delta) || delta>1e-9)
				Abort "LF changed the requested grid size or endpoints."
			endif
		endfor
		if (numpnts(xx_rqLat)!=4096 || numpnts(yy_rqLat)!=4096)
			Abort "LF must return one XX and YY coordinate per original sample."
		endif
		for (j=0; j<64; j+=1)
			for (i=0; i<64; i+=1)
				idx = i+64*j
				delta = abs(xx_rqLat[idx]-(0.25*i-rqLat_ux[i][j])) + abs(yy_rqLat[idx]-(0.25*j-rqLat_uy[i][j]))
				if (numtype(delta) || delta>1e-9)
					Abort "LF coordinates must equal r - u with X varying fastest."
				endif
				// Score the interior against the undistorted lattice, independently of u.
				if (fac==1 && i>=12 && i<52 && j>=12 && j<52)
					ideal = cos(kLat*0.25*i) + cos(kLat*0.25*j)
					rawSum += (rqLat[i][j]-ideal)^2
					fixedSum += (LF_rqLat[i][j]-ideal)^2
				endif
			endfor
		endfor
	endfor
	Print "LF interior RMS, raw and corrected:", sqrt(rawSum/1600), sqrt(fixedSum/1600)
	if (numtype(rawSum+fixedSum) || rawSum<=0 || fixedSum>0.5*rawSum)
		Abort "LF must reduce interior mean squared error by at least half."
	endif

	// A rectangular stack makes axis permutations visible, even at the edges.
	Make/O/D/N=(9,7,3) rqCube
	SetScale/P x,-3,0.5,"nm",rqCube
	SetScale/P y,5,0.25,"nm",rqCube
	SetScale/P z,-20,10,"mV",rqCube
	rqCube = p+10*q+100*r
	Make/FREE/D/N=63 idXMap, idYMap
	idXMap = -3+0.5*mod(p,9)
	idYMap = 5+0.25*floor(p/9)
	LFt(rqCube,idXMap,idYMap)
	Wave LF_rqCube
	for (axisID=0; axisID<3; axisID+=1)
		delta = abs(DimOffset(LF_rqCube,axisID)-DimOffset(rqCube,axisID)) + abs(DimDelta(LF_rqCube,axisID)-DimDelta(rqCube,axisID))
		if (DimSize(LF_rqCube,axisID)!=DimSize(rqCube,axisID) || numtype(delta) || delta!=0 || cmpstr(WaveUnits(LF_rqCube,axisID),WaveUnits(rqCube,axisID)))
			Abort "LFt changed the stack dimensions, scale or units."
		endif
	endfor
	for (idx=0; idx<189; idx+=1)
		i = mod(idx,9)
		j = mod(floor(idx/9),7)
		delta = LF_rqCube[i][j][floor(idx/63)]-(i+10*j+100*floor(idx/63))
		if (numtype(delta) || abs(delta)>1e-9)
			Abort "LFt changed an identity-mapped value."
		endif
	endfor

	Make/O/D/N=(9,7) rqShear
	SetScale/P y,5,0.25,"nm",rqShear
	rqShear = 3+0.25*y
	differentiatealongx(rqShear)
	Wave rqShear_epxy
	for (i=0; i<9; i+=1)
		delta = rqShear_epxy[i][0]-0.25
		if (numtype(delta) || abs(delta)>1e-9)
			Abort "First-row du_x/dy must equal 0.25."
		endif
	endfor
	SetDataFolder savedDF
	Print "PASS: rqScope LF, LFt and first-row shear derivative"
	return 1
End
