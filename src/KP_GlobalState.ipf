#pragma TextEncoding = "UTF-8"
#pragma rtGlobals=3
#pragma DefaultTab={3,20,4}

Function KP_EnsureRootGlobalVariable(name, defaultValue)
	String name
	Variable defaultValue

	String path = "root:" + name
	NVAR/Z existing = $path
	if (!NVAR_Exists(existing))
		Variable/G $path = defaultValue
	endif
End

Function KP_EnsureRootGlobalString(name, defaultValue)
	String name
	String defaultValue

	String path = "root:" + name
	SVAR/Z existing = $path
	if (!SVAR_Exists(existing))
		String/G $path = defaultValue
	endif
End

Function KP_EnsurePhysicalConstants()
	// Common SI constants used by modeling and command-line calculations.
	Variable/G root:q0 = 1.602176634e-19		// elementary charge [C]
	Variable/G root:h = 6.62607015e-34		// Planck constant [J s]
	Variable/G root:G0 = 3.87404586493e-5	// conductance quantum e^2/h [S]
	Variable/G root:muB = 9.2740100783e-24	// Bohr magneton [J/T]
	Variable/G root:kB = 1.380649e-23		// Boltzmann constant [J/K]
	Variable/G root:eV = 1.602176634e-19	// electron volt [J]
	Variable/G root:meV = 1.602176634e-22	// millielectron volt [J]
	Variable/G root:m0 = 9.1093837015e-31	// electron mass [kg]
	Variable/G root:epslon0 = 8.8541878128e-12	// vacuum permittivity [F/m]; keeps the historical KP spelling
End

Function KP_EnsureTemplateRootGlobals()
	KP_EnsureRootGlobalVariable("timesg", 3)
	KP_EnsureRootGlobalVariable("topgraphnum", 0)
	KP_EnsureRootGlobalVariable("topimagemin", 3.39009e-35)
	KP_EnsureRootGlobalVariable("topimagemax", 4747.39)
	KP_EnsureRootGlobalVariable("topimageminratio", 2.38308e-44)
	KP_EnsureRootGlobalVariable("topimagemaxratio", 0.0432301)
	KP_EnsureRootGlobalVariable("colorsetedc", 5)
	KP_EnsureRootGlobalVariable("colorsetedc2", 6)
	KP_EnsureRootGlobalVariable("colorinverseedc", 1)
	KP_EnsureRootGlobalVariable("topgraphnum1", 0)
	KP_EnsureRootGlobalVariable("topimagemin1", 0.0234619)
	KP_EnsureRootGlobalVariable("topimagemax1", 0.120291)
	KP_EnsureRootGlobalVariable("topimageminratio1", 0)
	KP_EnsureRootGlobalVariable("topimagemaxratio1", 1)
	KP_EnsureRootGlobalVariable("colorindexuser", 1)
	KP_EnsureRootGlobalVariable("colorsetedc3", 47)
	KP_EnsureRootGlobalVariable("typeofdata", 4)
	KP_EnsureRootGlobalVariable("minsetvar", 0)
	KP_EnsureRootGlobalVariable("maxsetvar", 0)
	KP_EnsureRootGlobalVariable("zn_cons", 2)
	KP_EnsureRootGlobalVariable("V_Flag", 0)

	KP_EnsureRootGlobalString("topgraphimage", "Zslice_g2_padFFT_Modula")
	KP_EnsureRootGlobalString("topgraphname", "Graph11")
	KP_EnsureRootGlobalString("topgraphcolor", "root:Packages:NewColortable:dvg_bwr_20_95_c54")
	KP_EnsureRootGlobalString("topgraphcolorinv", "0")
	KP_EnsureRootGlobalString("topgraphimage1", "")
	KP_EnsureRootGlobalString("topgraphname1", "")
	KP_EnsureRootGlobalString("topgraphcolor1", "Rainbow256")
	KP_EnsureRootGlobalString("topgraphcolorinv1", "0")
	KP_EnsureRootGlobalString("S_info", "")	// Retain the variable without an obsolete file-open hook.
End

Function KP_EnsureStartupGlobals()
	KP_EnsurePhysicalConstants()
	KP_EnsureTemplateRootGlobals()
End
// RQL29 BEGIN
// Silent analysis log. No Print, current-folder switch or file I/O on the capture path.
// Events are evidence of entry, arguments or output, never an implied success flag.
StrConstant RQL_HOME="root:Packages:rqScope:AnalysisLog:"
StrConstant RQL_COLUMNS="ID;Time;Stage;Procedure;Folder;Detail;Version;Command;Run"
Function/S RQL_N(val)
    Variable val
    String formatted
    sprintf formatted,"%.15g",val
    if (numtype(val)==0 && str2num(formatted)!=val)
        sprintf formatted,"%.17g",val
    endif
    return formatted
End

Function/S RQL_S(txt)
    String txt
    if (strlen(txt)==0)
        return "\"\""
    endif
    String s=ReplaceString("\\",txt,"\\\\")
    s=ReplaceString("\r",s,"\\r")
    s=ReplaceString("\n",s,"\\n")
    s=ReplaceString("\t",s,"\\t")
    return "\""+ReplaceString("\"",s,"\\\"")+"\""
End

Function/S RQL_W(dataWave)
    Wave/Z dataWave
    if (!WaveExists(dataWave))
        return "<no wave>"
    endif
    return RQL_S(GetWavesDataFolder(dataWave,2))
End

Function RQL_Mode()
    NVAR/Z level=$(RQL_HOME+"Level")
    if (!NVAR_Exists(level))
        return 1
    endif
    return level
End

Function RQL_Enabled(required)
    Variable required
    return RQL_Mode()>=required
End

Function RQL_Ensure()
    if (Exists("root:Packages") || Exists("root:Packages:rqScope") || Exists("root:Packages:rqScope:AnalysisLog"))
        return 0
    endif
    NewDataFolder/O root:Packages
    NewDataFolder/O root:Packages:rqScope
    NewDataFolder/O root:Packages:rqScope:AnalysisLog
    String dest=RQL_HOME+"Events"
    if (Exists(dest)==0)
        Make/T/N=(0,9) $dest
        Wave/T created=$dest
        Note created,"rqScope.AnalysisLog.v1"
        Variable k
        for(k=0;k<9;k+=1)
            SetDimLabel 1,k,$StringFromList(k,RQL_COLUMNS),created
        endfor
    endif
    Wave/Z/T data=$dest
    if (!WaveExists(data))
        return 0
    endif
    return WaveDims(data)==2 && DimSize(data,1)==9 && strsearch(note(data),"rqScope.AnalysisLog.v1",0)==0
End

Function RQL_Set(level)
    Variable level
    if (numtype(level) || level<0 || level>2 || round(level)!=level)
        return -1
    endif
    if (!RQL_Ensure())
        return -1
    endif
    Variable/G root:Packages:rqScope:AnalysisLog:Level=level
    return level
End

// Commands are suggestions only. Never execute user-supplied log text.
// Restrict automatic reconstruction to unambiguous, finite numbers and simple quoted identifiers.
Function/S RQL_Example(kind,action,detail)
    String kind,action,detail
    if (cmpstr(kind,"args") || strlen(detail)==0 || !GrepString(action,"^[a-zA-Z_][a-zA-Z_0-9]*$"))
        return ""
    endif
    // These two prompts include wave references or differ from their callback signature.
    if(!cmpstr(action,"ButtonProc_SumlayerFFT3Dc") || !cmpstr(action,"makeshearXimagec"))
        return ""
    endif
    String args="", token, value
    Variable i,j
    for(i=0;i<ItemsInList(detail,",");i+=1)
        token=StringFromList(i,detail,",")
        j=strsearch(token,"=",0)
        if(j<1)
            return ""
        endif
        value=token[j+1,inf]
        if (!GrepString(value,"^\"[a-zA-Z_][a-zA-Z_0-9:]*\"$"))
            if(!GrepString(value,"^[-+0-9.eE]+$") || numtype(str2num(value))!=0)
                return ""
            endif
        endif
        if(i)
            args+=", "
        endif
        args+=value
    endfor
    return action+"("+args+")"
End

Function RQL_Event(kind,action,detail,required)
    String kind,action,detail
    Variable required
    if (!RQL_Enabled(required))
        return 0
    endif
    Wave/T/Z data=$(RQL_HOME+"Events")
    if (!WaveExists(data))
        if (!RQL_Ensure())
            return -1
        endif
        Wave/T data=$(RQL_HOME+"Events")
    endif
    if (WaveDims(data)!=2 || DimSize(data,1)!=9 || strsearch(note(data),"rqScope.AnalysisLog.v1",0)!=0)
        return -1
    endif
    Variable n=DimSize(data,0), tm=DateTime
    String stack=GetRTStackInfo(0)
    if (!cmpstr(action,"getsinglests") && WhichListItem("gapdisGua2_3dplotf",stack,";",0,0)>=0)
        return 0
    endif
    String id=num2istr(n+1),runID=id
    // Join only a live enclosing callback. A later command cannot finish a cancelled dialog.
    if (n>0 && cmpstr(kind,"button") && cmpstr(kind,"control"))
        Variable pos=str2num(data[n-1][8])-1
        if (pos>=0 && pos<n && pos==round(pos))
            String parent=data[pos][3]
            if (strlen(parent) && WhichListItem(parent,stack,";",0,0)>=0)
                if (cmpstr(parent,action) || cmpstr(data[pos][2],kind))
                    runID=data[n-1][8]
                endif
            endif
        endif
    endif
    // A caller can have a pending Igor error here. Do not inspect or clear
    // its error flag. Verify the resize directly before filling the new row.
    if (NumberByKey("LOCK",WaveInfo(data,0))>0)
        return -1
    endif
    InsertPoints/M=0 n,1,data
    if (DimSize(data,0)!=n+1)
        return -1
    endif
    data[n][0]=id
    data[n][1]=Secs2Date(tm,-2)+" "+Secs2Time(tm,3)
    data[n][2]=kind
    data[n][3]=action
    data[n][4]=GetDataFolder(1)
    data[n][5]=detail
    data[n][6]=RQS_PanelBuild()
    data[n][7]=RQL_Example(kind,action,detail)
    data[n][8]=runID
    return 1
End

// Include the full wave path, storage and dimension scales. A data CRC detects
// ordinary same-name replacement. It cannot restore overwritten samples.
Function/S RQL_WaveInfo(src)
    Wave/Z src
    if(!WaveExists(src))
        return "missing wave"
    endif
    Variable i
    String text="wave="+RQL_W(src)+", type="+RQL_N(WaveType(src))+", dataUnit="+RQL_S(WaveUnits(src,-1))
    for(i=0;i<WaveDims(src);i+=1)
        text+=", dim"+num2istr(i)+"="+RQL_N(DimSize(src,i))+" @ "+RQL_N(DimOffset(src,i))+" step "+RQL_N(DimDelta(src,i))+" "+RQL_S(WaveUnits(src,i))
    endfor
    if (WaveType(src)>0)
        text+=", crc="+RQL_N(WaveCRC(0,src,0))
    endif
    return text
End

Function RQL_Input(action,src)
    String action
    Wave/Z src
    if(RQL_Enabled(1))
        return RQL_Event("input",action,RQL_WaveInfo(src),1)
    endif
    return 0
End

Function RQL_Output(action,src)
    String action
    Wave/Z src
    if(RQL_Enabled(1))
        return RQL_Event("output",action,RQL_WaveInfo(src),1)
    endif
    return 0
End

Function RQL_GapSummary(action,m,qc,detail)
    String action
    Wave m,qc,detail
    if (!RQL_Enabled(1))
        return 0
    endif
    Variable i,j,k,c,errors=0,early=0,dips=0,err,quit
    Make/FREE/D/N=10 counts=0
    for (i=0;i<DimSize(qc,0);i+=1)
        for (j=0;j<DimSize(qc,1);j+=1)
            c=qc[i][j]
            if (c>=-3 && c<=6)
                counts[c+3]+=1
            endif
            err=0
            quit=0
            for (k=1;k<=11;k+=(k<9 ? 4 : 2))
                err=err || (numtype(detail[i][j][k])==0 && detail[i][j][k]!=0)
                quit=quit || (numtype(detail[i][j][k+1])==0 && detail[i][j][k+1]!=0)
            endfor
            errors+=err
            early+=quit
            dips+=(detail[i][j][4]<0 || detail[i][j][8]<0)
        endfor
    endfor
    String msg
    sprintf msg,"noEstimate=%d, noFinite=%d, zero=%d, pending=%d, both=%d, left=%d, right=%d, fallback=%d, G=%d, L=%d, errorPixels=%d, nonzeroQuitPixels=%d, negativeAmpPixels=%d",counts[0],counts[1],counts[2],counts[3],counts[4],counts[5],counts[6],counts[7],counts[8],counts[9],errors,early,dips
    RQL_Output(action,m)
    return RQL_Event("summary",action,msg+", QC="+RQL_W(qc)+", fit="+RQL_W(detail),1)
End

// The panel holds a snapshot. A click always addresses the displayed ID even if
// another analysis has since appended events. No callbacks run on window activation.
Function RQL_Status(msg)
    String msg
    TitleBox rqlStatus,win=rqAnalysisLog,title=msg
End

Function/S RQL_CSVField(value)
    String value
    String dq=num2char(34)
    if (GrepString(value,"^[[:space:]]*[-+=@]"))
        value="'"+value
    endif
    return dq+ReplaceString(dq,value,dq+dq)+dq
End

Function/S RQL_Line(idx)
    Variable idx
    Wave/T data=$(RQL_HOME+"Events")
    String line=""
    Variable k
    for(k=0;k<9;k+=1)
        if(k)
            line+=","
        endif
        if(idx<0)
            line+=RQL_CSVField(StringFromList(k,RQL_COLUMNS))
        else
            line+=RQL_CSVField(data[idx][k])
        endif
    endfor
    return line
End

Function RQL_SaveCSV(filePath)
    String filePath
    if(!strlen(filePath) || !RQL_Ensure())
        return -1
    endif
    Variable refNum, idx
    Wave/T data=$(RQL_HOME+"Events")
    Open/Z refNum as filePath
    if(V_flag)
        return -1
    endif
    try
        for(idx=-1;idx<DimSize(data,0);idx+=1)
            fprintf refNum,"%s\r\n",RQL_Line(idx)
            AbortOnRTE
        endfor
    catch
        Variable err=GetRTError(1)
        Close refNum
        return -1
    endtry
    Close refNum
    return idx
End

Function RQL_Export()
    Variable refNum
    Open/D/M="Export all analysis events" refNum as "rqScope-AnalysisLog.csv"
    if(!strlen(S_fileName))
        return 0
    endif
    Variable n=RQL_SaveCSV(S_fileName)
    if(n<0)
        RQL_Status("Export failed. Check the destination.")
    else
        RQL_Status("Exported "+num2istr(n)+" events to CSV.")
    endif
End

Function RQL_Previous(idx)
    Variable idx
    Wave/T data=$(RQL_HOME+"Events")
    Variable i
    for(i=idx-1;i>=0;i-=1)
        if(cmpstr(data[i][8],data[idx][8]) && !cmpstr(data[i][2],data[idx][2]) && !cmpstr(data[i][3],data[idx][3]))
            return i
        endif
    endfor
    return -1
End

Function RQL_Field(caption,value)
    String caption,value
    Wave/T fields=$(RQL_HOME+"Fields")
    Variable row=DimSize(fields,0),i=0,j,stop
    do
        j=min(i+64,strlen(value))
        if (j<strlen(value))
            stop=strsearch(value,", ",j-2,1)
            if(stop>i+24)
                j=stop+2
            else
                // Igor indexes UTF-8 strings by byte. Keep a multibyte name intact.
                for(stop=0;stop<3;stop+=1)
                    if((char2num(value[j]) & 0xC0)!=0x80)
                        break
                    endif
                    j-=1
                endfor
            endif
        endif
        InsertPoints/M=0 row,1,fields
        fields[row][0]=SelectString(i>0,caption,"")
        fields[row][1]=value[i,j-1]
        row+=1
        i=j
    while(i<strlen(value))
End

Function RQL_Describe(idx,compare)
    Variable idx,compare
    Wave/T fields=$(RQL_HOME+"Fields")
    Wave/T data=$(RQL_HOME+"Events")
    Redimension/N=(0,2) fields
    Button rqlCopy,win=rqAnalysisLog,disable=2
    Button rqlCompare,win=rqAnalysisLog,disable=2
    Button rqlCmd,win=rqAnalysisLog,disable=2
    if(!(idx>=0 && idx<DimSize(data,0)))
        RQL_Field("No entries","Run an analysis and click Refresh. You can close this window while you work.")
        return 0
    endif
    Button rqlCopy,win=rqAnalysisLog,disable=0
    Button rqlCompare,win=rqAnalysisLog,disable=0
    if(strlen(data[idx][7]))
        Button rqlCmd,win=rqAnalysisLog,disable=0
    endif
    RQL_Field("Event "+data[idx][0],data[idx][3]+" / "+data[idx][2]+" / run "+data[idx][8]+" / v"+data[idx][6])
    RQL_Field("Folder",data[idx][4])
    RQL_Field("Details",SelectString(strlen(data[idx][5])>0,"Entry only",data[idx][5]))
    if(compare)
        Variable prev=RQL_Previous(idx)
        if(prev<0)
            RQL_Status("No earlier run with this procedure and stage.")
        else
            RQL_Field("Previous "+data[prev][0],data[prev][1]+" / run "+data[prev][8]+" / "+data[prev][4])
            RQL_Field("Details",SelectString(strlen(data[prev][5])>0,"Entry only",data[prev][5]))
            RQL_Status(SelectString(cmpstr(data[idx][5],data[prev][5])!=0,"Same recorded details. Check input and axis rows as well.","Recorded details differ.  Compare the two entries below."))
        endif
    endif
    if(strlen(data[idx][7]))
        RQL_Field("Command",data[idx][7])
    endif
    ListBox rqlFields,win=rqAnalysisLog,row=0
End

Function RQL_Refresh()
    Wave/T data=$(RQL_HOME+"Events")
    Wave/T shown=$(RQL_HOME+"Recent")
    Variable n=DimSize(data,0), k=min(1000,n)
    Redimension/N=(k,6) shown
    if(k)
        shown[][0]=data[n-1-p][0]
        shown[][1]=data[n-1-p][1]
        shown[][2]=data[n-1-p][8]
        shown[][3]=data[n-1-p][2]
        shown[][4]=data[n-1-p][3]
        shown[][5]=data[n-1-p][5]
        ListBox rqlList,win=rqAnalysisLog,selRow=0,row=0
    endif
    PopupMenu rqlMode,win=rqAnalysisLog,mode=(1+RQL_Mode())
    RQL_Status("Latest "+num2istr(k)+" of "+num2istr(n)+" events.  Select a row to inspect it.  Save the experiment to keep the log.")
    RQL_Describe(n-1,0)
End

Function RQL_Select(lba) : ListBoxControl
    STRUCT WMListboxAction &lba
    if(lba.eventCode==4 || lba.eventCode==5 || lba.eventCode==6 || lba.eventCode==7)
        Wave/T shown=$(RQL_HOME+"Recent")
        if(lba.row>=0 && lba.row<DimSize(shown,0))
            RQL_Status("Compare uses the same procedure and stage in an earlier run. Commands are suggestions only.")
            RQL_Describe(str2num(shown[lba.row][0])-1,0)
        endif
    endif
    return 0
End

Function RQL_Change(ctrlName,popNum,popStr) : PopupMenuControl
    String ctrlName,popStr
    Variable popNum
    RQL_Set(popNum-1)
    RQL_Refresh()
End

Function RQL_Click(ctrlName) : ButtonControl
    String ctrlName
    if(!cmpstr(ctrlName,"rqlRefresh"))
        RQL_Refresh()
        return 0
    endif
    if(!cmpstr(ctrlName,"rqlExport"))
        RQL_Export()
        return 0
    endif
    ControlInfo/W=rqAnalysisLog rqlList
    Wave/T shown=$(RQL_HOME+"Recent")
    Wave/T data=$(RQL_HOME+"Events")
    if(!(V_value>=0 && V_value<DimSize(shown,0)))
        return 0
    endif
    Variable idx=str2num(shown[V_value][0])-1
    if(!(idx>=0 && idx<DimSize(data,0)))
        return 0
    endif
    strswitch(ctrlName)
        case "rqlCompare":
            RQL_Describe(idx,1)
            break
        case "rqlCopy":
            PutScrapText RQL_Line(idx)
            RQL_Status("Copied the selected event as one CSV row.")
            break
        case "rqlCmd":
            if(strlen(data[idx][7]))
                PutScrapText data[idx][7]
                RQL_Status("Copied the suggested command. Check data, folder and settings before running it.")
            endif
            break
    endswitch
End

Function RQL_Open()
    if(!RQL_Ensure())
        DoAlert 0,"Analysis log unavailable. Check the reserved rqScope data folder."
        return -1
    endif
    DoWindow/F rqAnalysisLog
    if(!V_flag)
        Make/O/T/N=(0,6) root:Packages:rqScope:AnalysisLog:Recent
        Make/O/T/N=(0,2) root:Packages:rqScope:AnalysisLog:Fields
        Make/O/T/N=6 root:Packages:rqScope:AnalysisLog:Headings={"ID","Local time","Run","Stage","Procedure","Details"}
        NewPanel/K=1/N=rqAnalysisLog/W=(85,65,981,655) as "rqScope  |  Analysis Log"
        TitleBox rqlHeading,pos={16,12},title="Analysis Log",fSize=18,fStyle=1,frame=0,fColor=(5200,15800,23500)
        PopupMenu rqlMode,pos={320,11},title="Recording",value="Off;Standard;Detailed",proc=RQL_Change
        Button rqlRefresh,pos={619,9},size={112,28},title="Refresh",proc=RQL_Click
        Button rqlExport,pos={741,9},size={139,28},title="Export CSV...",proc=RQL_Click
        TitleBox rqlStatus,pos={16,45},frame=0,fSize=12,title=" "
        ListBox rqlList,pos={16,70},size={864,260},listWave=root:Packages:rqScope:AnalysisLog:Recent
        ListBox rqlList,titleWave=root:Packages:rqScope:AnalysisLog:Headings,widths={43,154,47,77,232,280},mode=1,fSize=12,proc=RQL_Select
        TitleBox rqlCaption,pos={16,348},title="Selected event",fSize=14,fStyle=1,frame=0
        Button rqlCompare,pos={362,340},size={178,28},title="Compare previous",proc=RQL_Click
        Button rqlCopy,pos={550,340},size={148,28},title="Copy event",proc=RQL_Click
        Button rqlCmd,pos={708,340},size={172,28},title="Copy command",proc=RQL_Click
        ListBox rqlFields,pos={16,379},size={864,194},listWave=root:Packages:rqScope:AnalysisLog:Fields,mode=0,widths={115,720},fSize=12
    endif
    RQL_Refresh()
    return 0
End
// RQL29 END
