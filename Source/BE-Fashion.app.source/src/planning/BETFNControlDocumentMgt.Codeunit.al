/// <summary>
/// [planning]
/// Modules: 
/// </summary>
codeunit 5138635 "BET FN Control Document Mgt"
{
    // //### 070803 : Layout 'LIMIT' beim Erstellen der Einkaufsplanung übernehmen
    // //### 070918 : Zeilen ohne Datum nicht mit betrachten!
    // //### 090618 : VJ-Zahlen-Berechnung für Kontrollbeleg: Vergleichsindex mit verwenden
    // //###          (Bsp.: Fil. 102 soll VJ-Werte von 101 bekommen)
    // 
    // BEDAV LINK 110202 : Markierung Ist/Plan für alle Zeilen, nicht nur Planzeilen filtern (für Demo!)
    // BEDAV LINK 120801 : für aktuellen Monat nichtmehr alle offenen Orders der letzten Monate einrechnen!
    // 
    // BEDAV ASH 141103 : Erstellen Kontrollbeleg - RefCube-Zeilen: gleiche Zeilennummer wie PlanCube verwenden

    ObsoleteState = Pending;
    ObsoleteTag = '22.3';
    ObsoleteReason = '#19247 Pending removal - codeunit will be removed in future updates';


    var
        ImportingPlanningDataLbl: Label 'Importing planning data\@1@@@@@@@@@@@@@@@@@@';

    /// <summary>
    /// CreateControlDocumentManual.
    /// </summary>
    /// <param name="DocNo_P">Code[20].</param>
    procedure CreateControlDocumentManual(DocNo_P: Code[20])
    var
        ControlDoc_LT: Record "BET FN Planning Document";
        PlanSetup_LT: Record "BET FN Planning Setup";
        PlanView_LT: Record "BET FN Planning View";
        RefValueMgmt_LC: Codeunit "BET FN Reference Value Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NewDocNo_L: Code[20];
        CreateControlDocumentQst: Label 'Create control document?';
        ShowNewDocumentQst: Label 'Show new document %1 ?', Comment = '%1';
    begin
        if not ConfirmManagement.GetResponse(CreateControlDocumentQst, false) then
            exit;

        //### erstmal neue Belegnummer holen...
        PlanSetup_LT.Get();
        if PlanSetup_LT."No. Series" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Planning Setup", PlanSetup_LT.FieldNo("No. Series"));
        NewDocNo_L := NoSeries.GetNextNo(PlanSetup_LT."No. Series", WorkDate(), true);

        //### wenn nicht gespeicherte Views existieren, dann Warnmeldung!
        //if PlanDocMgmt_LC.ExistUnsavedLines(DocNo_P) then
        //  if not Confirm(Text002_L) then
        //    exit;

        //### wenn nicht aktuelle Views existieren, dann müssen diese zuvor erst noch aktualisiert werden!
        //PlanDocMgmt_LC.UpdateAllOldLines(DocNo_P);

        //### Ebenen aufbauen:
        CreateControlDocument(DocNo_P, NewDocNo_L);

        //### VJ-Werte berechnen:
        ControlDoc_LT.Get(NewDocNo_L);
        RefValueMgmt_LC.CalcReferenceValueCube(ControlDoc_LT);

        //### autom. Planwerte importieren (in Planvorgabe-Felder):
        ImportFromPlanningEntries(ControlDoc_LT, true);     //### true: Befüllen der Planwerte

        //### kompletten Beleg noch einmal aktualisieren (Plan/Ist-Zeilen markieren, Ist-Werte, Freies Limit, etc.)
        UpdateControlDocComplete(ControlDoc_LT);

        PlanView_LT.Init();
        if ConfirmManagement.GetResponse(StrSubstNo(ShowNewDocumentQst, NewDocNo_L), true) then begin
            PlanView_LT.Reset();
            PlanView_LT.SetCurrentKey("Planning Document No.", "Planning Document Level", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
            PlanView_LT.SetRange("Planning Document No.", NewDocNo_L);
            PlanView_LT.SetRange("Planning Document Level", 0);
            Page.Run(Page::"BET FN Planning View OTB", PlanView_LT);
        end;
    end;

    /// <summary>
    /// CreateControlDocument.
    /// </summary>
    /// <param name="OldDocNo_P">Code[20].</param>
    /// <param name="NewDocNo_P">Code[20].</param>
    procedure CreateControlDocument(OldDocNo_P: Code[20]; NewDocNo_P: Code[20])
    var
        LevelBuffer_LT: Record "BET FN Planning Doc Lvl Buf";
        LevelBufferNew_LT: Record "BET FN Planning Doc Lvl Buf";
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanDocNew_LT: Record "BET FN Planning Document";
        DateRef_LT: Record "BET FN Planning Document D Ref";
        DateRefNew_LT: Record "BET FN Planning Document D Ref";
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        PlanDocLevelNew_LT: Record "BET FN Planning Document Level";
        PlanCube_LT: Record "BET FN Planning Value Cube";
        PlanCubeNew_LT: Record "BET FN Planning Value Cube";
        PlanView_LT: Record "BET FN Planning View";
        PlanViewNew_LT: Record "BET FN Planning View";
        RefCube_LT: Record "BET FN Reference Value Cube";
        RefCubeNew_LT: Record "BET FN Reference Value Cube";
        Window_L: Dialog;
        i_L: Integer;
        total_L: Integer;
        ControlDocumentForLbl: Label 'Control document for ';
        CreateControlDocumentLbl: Label 'Create control document...\@1@@@@@@@@@@@@@@@@@@@@@@@@@';
    begin
        //### leeren Kontrollbeleg erstellen:
        total_L := 0;
        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetRange("Planning Document No.", OldDocNo_P);
        total_L += PlanDocLevel_LT.Count();
        PlanView_LT.Reset();
        PlanView_LT.SetRange("Planning Document No.", OldDocNo_P);
        total_L += PlanView_LT.Count();
        PlanCube_LT.Reset();
        PlanCube_LT.SetRange("Planning Document No.", OldDocNo_P);
        total_L += PlanCube_LT.Count();
        RefCube_LT.Reset();
        RefCube_LT.SetRange("Planning Document No.", OldDocNo_P);
        total_L += RefCube_LT.Count();
        DateRef_LT.Reset();
        DateRef_LT.SetRange("Planning Document No.", OldDocNo_P);
        total_L += DateRef_LT.Count();
        LevelBuffer_LT.Reset();
        LevelBuffer_LT.SetRange("Planning Document No.", OldDocNo_P);
        total_L += LevelBuffer_LT.Count();

        Window_L.Open(CreateControlDocumentLbl);
        i_L := 1;

        //### Kontrollbelegkopf:
        PlanDoc_LT.Reset();
        PlanDoc_LT.SetRange("No.", OldDocNo_P);
        if PlanDoc_LT.FindFirst() then begin
            PlanDocNew_LT.TransferFields(PlanDoc_LT, false);
            PlanDocNew_LT."No." := NewDocNo_P;
            PlanDocNew_LT.Description := ControlDocumentForLbl + PlanDoc_LT."No.";
            PlanDocNew_LT."Related Planning Document No." := OldDocNo_P;    //### Belegnummer des Originalbeleges
            PlanDocNew_LT.Status := PlanDoc_LT.Status::Open;
            PlanDocNew_LT."Planning Values Exported" := 0DT;
            PlanDocNew_LT."Planning Document Created" := CurrentDateTime();
            PlanDocNew_LT."Timestamp Planning Values" := CurrentDateTime();
            PlanDocNew_LT."Timestamp Reference Values" := CurrentDateTime();
            PlanDocNew_LT."Document Type" := PlanDocNew_LT."Document Type"::"Control Document";
            PlanDocNew_LT."Distribution Type" := PlanDocNew_LT."Distribution Type"::Planwerte;
            PlanDocNew_LT.Insert();
        end;


        //### Datumstabelle:
        DateRef_LT.Reset();
        DateRef_LT.SetRange("Planning Document No.", OldDocNo_P);
        if DateRef_LT.FindSet() then
            repeat
                Window_L.Update(1, Round(i_L / total_L * 9999, 1));
                i_L += 1;
                DateRefNew_LT.Init();
                DateRefNew_LT.TransferFields(DateRef_LT);
                DateRefNew_LT."Planning Document No." := NewDocNo_P;
                DateRefNew_LT.Insert();
            until DateRef_LT.Next() = 0;


        //### Ebenen:
        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetRange("Planning Document No.", OldDocNo_P);
        if PlanDocLevel_LT.FindSet() then
            repeat
                Window_L.Update(1, Round(i_L / total_L * 9999, 1));
                i_L += 1;
                PlanDocLevelNew_LT.Init();
                PlanDocLevelNew_LT.TransferFields(PlanDocLevel_LT);
                PlanDocLevelNew_LT."Planning Document No." := NewDocNo_P;
                PlanDocLevelNew_LT."Timestamp Planning Values" := PlanDocNew_LT."Timestamp Planning Values";
                PlanDocLevelNew_LT.Insert();
            until PlanDocLevel_LT.Next() = 0;

        //### Puffertabelle:
        LevelBuffer_LT.Reset();
        LevelBuffer_LT.SetRange("Planning Document No.", OldDocNo_P);
        if LevelBuffer_LT.FindSet() then
            repeat
                Window_L.Update(1, Round(i_L / total_L * 9999, 1));
                i_L += 1;
                LevelBufferNew_LT.Init();
                LevelBufferNew_LT.TransferFields(LevelBuffer_LT);
                LevelBufferNew_LT."Planning Document No." := NewDocNo_P;
                LevelBufferNew_LT.Insert();
            until LevelBuffer_LT.Next() = 0;


        //### PlanCube:
        PlanCube_LT.Reset();
        PlanCube_LT.SetCurrentKey("Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        PlanCube_LT.SetRange("Planning Document No.", OldDocNo_P);
        if PlanCube_LT.FindSet() then
            repeat
                Window_L.Update(1, Round(i_L / total_L * 9999, 1));
                i_L += 1;
                PlanCubeNew_LT.Init();
                PlanCubeNew_LT."Planning Document No." := NewDocNo_P;
                PlanCubeNew_LT."Index 1" := PlanCube_LT."Index 1";
                PlanCubeNew_LT."Index 2" := PlanCube_LT."Index 2";
                PlanCubeNew_LT."Index 3" := PlanCube_LT."Index 3";
                PlanCubeNew_LT."Index 4" := PlanCube_LT."Index 4";
                PlanCubeNew_LT."Index 5" := PlanCube_LT."Index 5";
                PlanCubeNew_LT.Date := PlanCube_LT.Date;
                PlanCubeNew_LT."First Month" := PlanCube_LT."First Month";
                PlanCubeNew_LT."Last Month" := PlanCube_LT."Last Month";
                PlanCubeNew_LT."Time-Stamp" := PlanDocNew_LT."Timestamp Planning Values";
                Clear(PlanCubeNew_LT."Entry No.");
                PlanCubeNew_LT.Insert();
            until PlanCube_LT.Next() = 0;


        //### RefCube:
        RefCube_LT.Reset();
        RefCube_LT.SetCurrentKey("Planning Document No.");
        RefCube_LT.SetRange("Planning Document No.", OldDocNo_P);
        if RefCube_LT.FindSet() then
            repeat
                Window_L.Update(1, Round(i_L / total_L * 9999, 1));
                i_L += 1;
                RefCubeNew_LT.Init();
                RefCubeNew_LT."Planning Document No." := NewDocNo_P;
                RefCubeNew_LT."Time-Stamp" := PlanDocNew_LT."Timestamp Planning Values";
                RefCubeNew_LT."Index 1" := RefCube_LT."Index 1";
                RefCubeNew_LT."Index 2" := RefCube_LT."Index 2";
                RefCubeNew_LT."Index 3" := RefCube_LT."Index 3";
                RefCubeNew_LT."Index 4" := RefCube_LT."Index 4";
                RefCubeNew_LT."Index 5" := RefCube_LT."Index 5";
                RefCubeNew_LT.Date := RefCube_LT.Date;
                RefCubeNew_LT."First Month" := RefCube_LT."First Month";
                RefCubeNew_LT."Last Month" := RefCube_LT."Last Month";

                //### BEDAV ASH 141103... : gleiche Zeilennummer wie PlanCube verwenden!
                //Clear(RefCubeNew_LT."Entry No.");
                PlanCube_LT.Reset();
                PlanCube_LT.SetCurrentKey("Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
                PlanCube_LT.SetRange("Planning Document No.", NewDocNo_P);
                PlanCube_LT.SetRange("Index 1", RefCubeNew_LT."Index 1");
                PlanCube_LT.SetRange("Index 2", RefCubeNew_LT."Index 2");
                PlanCube_LT.SetRange("Index 3", RefCubeNew_LT."Index 3");
                PlanCube_LT.SetRange("Index 4", RefCubeNew_LT."Index 4");
                PlanCube_LT.SetRange("Index 5", RefCubeNew_LT."Index 5");
                PlanCube_LT.SetRange("Index 6", RefCubeNew_LT."Index 6");

                DateRef_LT.Reset();
                DateRef_LT.SetRange("Planning Document No.", NewDocNo_P);
                DateRef_LT.SetRange("Reference Date", RefCubeNew_LT.Date);
                DateRef_LT.FindFirst();
                PlanCube_LT.SetRange(Date, DateRef_LT.Date);
                PlanCube_LT.FindFirst();
                RefCubeNew_LT."Entry No." := PlanCube_LT."Entry No.";
                //### ...BEDAV ASH 141103

                RefCubeNew_LT.Insert();
            until RefCube_LT.Next() = 0;


        //### PlanView:
        PlanView_LT.Reset();
        PlanView_LT.SetCurrentKey("Planning Document No.");
        PlanView_LT.SetRange("Planning Document No.", OldDocNo_P);
        if PlanView_LT.FindSet() then
            repeat
                Window_L.Update(1, Round(i_L / total_L * 9999, 1));
                i_L += 1;

                PlanViewNew_LT.Init();
                Clear(PlanViewNew_LT."View Entry No.");
                PlanViewNew_LT."Planning Document No." := NewDocNo_P;
                PlanViewNew_LT."Planning Document Level" := PlanView_LT."Planning Document Level";
                PlanViewNew_LT."Line Type" := PlanViewNew_LT."Line Type"::Plan;
                PlanViewNew_LT."Timestamp Planning Values" := PlanDocNew_LT."Timestamp Planning Values" - 60000;
                PlanViewNew_LT."Timestamp Reference Values" := PlanDocNew_LT."Timestamp Planning Values" - 60000;
                PlanViewNew_LT."Index 1" := PlanView_LT."Index 1";
                PlanViewNew_LT."Index 2" := PlanView_LT."Index 2";
                PlanViewNew_LT."Index 3" := PlanView_LT."Index 3";
                PlanViewNew_LT."Index 4" := PlanView_LT."Index 4";
                PlanViewNew_LT."Index 5" := PlanView_LT."Index 5";
                PlanViewNew_LT."Index 6" := PlanView_LT."Index 6";
                PlanViewNew_LT.Date := PlanView_LT.Date;
                PlanViewNew_LT."Description 1" := PlanView_LT."Description 1";
                PlanViewNew_LT."Description 2" := PlanView_LT."Description 2";
                PlanViewNew_LT."Description 3" := PlanView_LT."Description 3";
                PlanViewNew_LT."Description 4" := PlanView_LT."Description 4";
                PlanViewNew_LT."Description 5" := PlanView_LT."Description 5";
                PlanViewNew_LT."Description 6" := PlanView_LT."Description 6";
                PlanViewNew_LT.Insert();
            until PlanView_LT.Next() = 0;

        Window_L.Close();
    end;

    /// <summary>
    /// ImportFromPlanningEntries.
    /// </summary>
    /// <param name="PlanDoc_PT">Record "BET FN Planning Document".</param>
    /// <param name="FirstImport_P">Boolean.</param>
    procedure ImportFromPlanningEntries(PlanDoc_PT: Record "BET FN Planning Document"; FirstImport_P: Boolean)
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        OTBEntry_LT: Record "BET FN Planning Entry (DWH)";
        PlanCube_LT: Record "BET FN Planning Value Cube";
        datetime1_L: DateTime;
        Window_L: Dialog;
        i_L: Integer;
        total_L: Integer;
    begin
        //### Planwerte aus Planungsposten in Beleg einlesen
        if PlanDoc_PT."Document Type" <> PlanDoc_PT."Document Type"::"Control Document" then
            exit;

        datetime1_L := CurrentDateTime();

        OTBEntry_LT.Reset();
        OTBEntry_LT.LockTable();
        //OTBEntry_LT.SetCurrentKey(.....);
        //OTBEntry_LT.SetRange("Purchaser Code", PlanDoc_PT."Purchaser Code");
        OTBEntry_LT.SetRange(Season, PlanDoc_PT."Planning Season");
        OTBEntry_LT.SetRange("Financial Year", PlanDoc_PT."Financial Year");

        PlanCube_LT.Reset();
        PlanCube_LT.SetCurrentKey("Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        PlanCube_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");

        //### nur die Monate aktualisieren, welche noch nicht um sind:
        //PlanCube_LT.SetFilter(Date, '>%1', );

        if PlanCube_LT.FindSet(true) then begin
            i_L := 0;
            total_L := PlanCube_LT.Count();
            Window_L.Open(ImportingPlanningDataLbl);

            //### welche Ebenen werden verwendet:
            PlanDocLevel_LT.Reset();
            PlanDocLevel_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");
            PlanDocLevel_LT.SetRange("Path End", true);
            PlanDocLevel_LT.FindFirst();

            repeat
                if (i_L mod 100) = 0 then
                    Window_L.Update(1, Round(i_L / total_L * 9999, 1));
                i_L += 1;

                OTBEntry_LT.SetRange("Posting Date", PlanCube_LT.Date);

                case PlanDocLevel_LT."Index Table No. 1" of
                    Database::"Country/Region":
                        OTBEntry_LT.SetRange("Country Code", PlanCube_LT."Index 1");   //### Land
                    Database::Location:
                        OTBEntry_LT.SetRange("Location Code", PlanCube_LT."Index 1");   //### Lagerort
                    Database::Customer:
                        OTBEntry_LT.SetRange("Customer No.", PlanCube_LT."Index 1");    //### Debitor
                    Database::Vendor:
                        OTBEntry_LT.SetRange("Vendor No.", PlanCube_LT."Index 1");    //### Kreditor
                    Database::Item:
                        OTBEntry_LT.SetRange("Item No.", PlanCube_LT."Index 1");   //### Artikel
                    Database::"Item Category":
                        OTBEntry_LT.SetRange("Item Category", PlanCube_LT."Index 1");    //### Warengruppe
                    Database::"BET FN Division":
                        OTBEntry_LT.SetRange(Division, PlanCube_LT."Index 1");   //### Abteilung
                    Database::"BET FN Brand":
                        OTBEntry_LT.SetRange(Brand, PlanCube_LT."Index 1");   //### Marke
                    Database::"BET FN Agent":
                        OTBEntry_LT.SetRange(Agent, PlanCube_LT."Index 1");   //### Vertreter
                    Database::"BET FN Price Classification":
                        OTBEntry_LT.SetRange("Price Range", PlanCube_LT."Index 1");   //### Preislage
                    Database::"BET FN Main Waregroup":
                        OTBEntry_LT.SetRange("Main Waregroup", PlanCube_LT."Index 1");    //### HWG
                    Database::"BET FN Location Group":
                        OTBEntry_LT.SetRange("Location Group", PlanCube_LT."Index 1");    //### Filialgruppe
                                                                                          //.... OTBEntry_LT."Fashion Grade"    //### Modegrad

                    //### FDim:
                    Database::"BET FN Fashion Dimension 1":
                        OTBEntry_LT.SetRange(FDim1, PlanCube_LT."Index 1");   //### FDim1
                    Database::"BET FN Fashion Dimension 2":
                        OTBEntry_LT.SetRange(FDim2, PlanCube_LT."Index 1");   //### FDim2
                    Database::"BET FN Fashion Dimension 3":
                        OTBEntry_LT.SetRange(FDim3, PlanCube_LT."Index 1");   //### FDim3
                    Database::"BET FN Fashion Dimension 4":
                        OTBEntry_LT.SetRange(FDim4, PlanCube_LT."Index 1");   //### FDim4
                    Database::"BET FN Fashion Dimension 5":
                        OTBEntry_LT.SetRange(FDim5, PlanCube_LT."Index 1");   //### FDim5
                    Database::"BET FN Fashion Dimension 6":
                        OTBEntry_LT.SetRange(FDim6, PlanCube_LT."Index 1");   //### FDim6
                    Database::"BET FN Fashion Dimension 7":
                        OTBEntry_LT.SetRange(FDim7, PlanCube_LT."Index 1");   //### FDim7
                    Database::"BET FN Fashion Dimension 8":
                        OTBEntry_LT.SetRange(FDim8, PlanCube_LT."Index 1");   //### FDim8
                    Database::"BET FN Fashion Dimension 9":
                        OTBEntry_LT.SetRange(FDim9, PlanCube_LT."Index 1");   //### FDim9
                    Database::"BET FN Fashion Dimension 10":
                        OTBEntry_LT.SetRange(FDim10, PlanCube_LT."Index 1");   //### FDim10

                // ---> hier weitere benötigte Felder eintragen

                end;

                case PlanDocLevel_LT."Index Table No. 2" of
                    Database::"Country/Region":
                        OTBEntry_LT.SetRange("Country Code", PlanCube_LT."Index 2");   //### Land
                    Database::Location:
                        OTBEntry_LT.SetRange("Location Code", PlanCube_LT."Index 2");   //### Lagerort
                    Database::Customer:
                        OTBEntry_LT.SetRange("Customer No.", PlanCube_LT."Index 2");    //### Debitor
                    Database::Vendor:
                        OTBEntry_LT.SetRange("Vendor No.", PlanCube_LT."Index 2");    //### Kreditor
                    Database::Item:
                        OTBEntry_LT.SetRange("Item No.", PlanCube_LT."Index 2");   //### Artikel
                    Database::"Item Category":
                        OTBEntry_LT.SetRange("Item Category", PlanCube_LT."Index 2");    //### Warengruppe
                    Database::"BET FN Division":
                        OTBEntry_LT.SetRange(Division, PlanCube_LT."Index 2");   //### Abteilung
                    Database::"BET FN Brand":
                        OTBEntry_LT.SetRange(Brand, PlanCube_LT."Index 2");   //### Marke
                    Database::"BET FN Agent":
                        OTBEntry_LT.SetRange(Agent, PlanCube_LT."Index 2");   //### Vertreter
                    Database::"BET FN Price Classification":
                        OTBEntry_LT.SetRange("Price Range", PlanCube_LT."Index 2");   //### Preislage
                    Database::"BET FN Main Waregroup":
                        OTBEntry_LT.SetRange("Main Waregroup", PlanCube_LT."Index 2");    //### HWG
                    Database::"BET FN Location Group":
                        OTBEntry_LT.SetRange("Location Group", PlanCube_LT."Index 2");    //### Filialgruppe

                    //### FDim:
                    Database::"BET FN Fashion Dimension 1":
                        OTBEntry_LT.SetRange(FDim1, PlanCube_LT."Index 2");   //### FDim1
                    Database::"BET FN Fashion Dimension 2":
                        OTBEntry_LT.SetRange(FDim2, PlanCube_LT."Index 2");   //### FDim2
                    Database::"BET FN Fashion Dimension 3":
                        OTBEntry_LT.SetRange(FDim3, PlanCube_LT."Index 2");   //### FDim3
                    Database::"BET FN Fashion Dimension 4":
                        OTBEntry_LT.SetRange(FDim4, PlanCube_LT."Index 2");   //### FDim4
                    Database::"BET FN Fashion Dimension 5":
                        OTBEntry_LT.SetRange(FDim5, PlanCube_LT."Index 2");   //### FDim5
                    Database::"BET FN Fashion Dimension 6":
                        OTBEntry_LT.SetRange(FDim6, PlanCube_LT."Index 2");   //### FDim6
                    Database::"BET FN Fashion Dimension 7":
                        OTBEntry_LT.SetRange(FDim7, PlanCube_LT."Index 2");   //### FDim7
                    Database::"BET FN Fashion Dimension 8":
                        OTBEntry_LT.SetRange(FDim8, PlanCube_LT."Index 2");   //### FDim8
                    Database::"BET FN Fashion Dimension 9":
                        OTBEntry_LT.SetRange(FDim9, PlanCube_LT."Index 2");   //### FDim9
                    Database::"BET FN Fashion Dimension 10":
                        OTBEntry_LT.SetRange(FDim10, PlanCube_LT."Index 2");   //### FDim10
                end;

                case PlanDocLevel_LT."Index Table No. 3" of
                    Database::"Country/Region":
                        OTBEntry_LT.SetRange("Country Code", PlanCube_LT."Index 3");   //### Land
                    Database::Location:
                        OTBEntry_LT.SetRange("Location Code", PlanCube_LT."Index 3");   //### Lagerort
                    Database::Customer:
                        OTBEntry_LT.SetRange("Customer No.", PlanCube_LT."Index 3");    //### Debitor
                    Database::Vendor:
                        OTBEntry_LT.SetRange("Vendor No.", PlanCube_LT."Index 3");    //### Kreditor
                    Database::Item:
                        OTBEntry_LT.SetRange("Item No.", PlanCube_LT."Index 3");   //### Artikel
                    Database::"Item Category":
                        OTBEntry_LT.SetRange("Item Category", PlanCube_LT."Index 3");    //### Warengruppe
                    Database::"BET FN Division":
                        OTBEntry_LT.SetRange(Division, PlanCube_LT."Index 3");   //### Abteilung
                    Database::"BET FN Brand":
                        OTBEntry_LT.SetRange(Brand, PlanCube_LT."Index 3");   //### Marke
                    Database::"BET FN Agent":
                        OTBEntry_LT.SetRange(Agent, PlanCube_LT."Index 3");   //### Vertreter
                    Database::"BET FN Price Classification":
                        OTBEntry_LT.SetRange("Price Range", PlanCube_LT."Index 3");   //### Preislage
                    Database::"BET FN Main Waregroup":
                        OTBEntry_LT.SetRange("Main Waregroup", PlanCube_LT."Index 3");    //### HWG
                    Database::"BET FN Location Group":
                        OTBEntry_LT.SetRange("Location Group", PlanCube_LT."Index 3");    //### Filialgruppe

                    //### FDim:
                    Database::"BET FN Fashion Dimension 1":
                        OTBEntry_LT.SetRange(FDim1, PlanCube_LT."Index 3");   //### FDim1
                    Database::"BET FN Fashion Dimension 2":
                        OTBEntry_LT.SetRange(FDim2, PlanCube_LT."Index 3");   //### FDim2
                    Database::"BET FN Fashion Dimension 3":
                        OTBEntry_LT.SetRange(FDim3, PlanCube_LT."Index 3");   //### FDim3
                    Database::"BET FN Fashion Dimension 4":
                        OTBEntry_LT.SetRange(FDim4, PlanCube_LT."Index 3");   //### FDim4
                    Database::"BET FN Fashion Dimension 5":
                        OTBEntry_LT.SetRange(FDim5, PlanCube_LT."Index 3");   //### FDim5
                    Database::"BET FN Fashion Dimension 6":
                        OTBEntry_LT.SetRange(FDim6, PlanCube_LT."Index 3");   //### FDim6
                    Database::"BET FN Fashion Dimension 7":
                        OTBEntry_LT.SetRange(FDim7, PlanCube_LT."Index 3");   //### FDim7
                    Database::"BET FN Fashion Dimension 8":
                        OTBEntry_LT.SetRange(FDim8, PlanCube_LT."Index 3");   //### FDim8
                    Database::"BET FN Fashion Dimension 9":
                        OTBEntry_LT.SetRange(FDim9, PlanCube_LT."Index 3");   //### FDim9
                    Database::"BET FN Fashion Dimension 10":
                        OTBEntry_LT.SetRange(FDim10, PlanCube_LT."Index 3");   //### FDim10
                end;

                case PlanDocLevel_LT."Index Table No. 4" of
                    Database::"Country/Region":
                        OTBEntry_LT.SetRange("Country Code", PlanCube_LT."Index 4");   //### Land
                    Database::Location:
                        OTBEntry_LT.SetRange("Location Code", PlanCube_LT."Index 4");   //### Lagerort
                    Database::Customer:
                        OTBEntry_LT.SetRange("Customer No.", PlanCube_LT."Index 4");    //### Debitor
                    Database::Vendor:
                        OTBEntry_LT.SetRange("Vendor No.", PlanCube_LT."Index 4");    //### Kreditor
                    Database::Item:
                        OTBEntry_LT.SetRange("Item No.", PlanCube_LT."Index 4");   //### Artikel
                    Database::"Item Category":
                        OTBEntry_LT.SetRange("Item Category", PlanCube_LT."Index 4");    //### Warengruppe
                    Database::"BET FN Division":
                        OTBEntry_LT.SetRange(Division, PlanCube_LT."Index 4");   //### Abteilung
                    Database::"BET FN Brand":
                        OTBEntry_LT.SetRange(Brand, PlanCube_LT."Index 4");   //### Marke
                    Database::"BET FN Agent":
                        OTBEntry_LT.SetRange(Agent, PlanCube_LT."Index 4");   //### Vertreter
                    Database::"BET FN Price Classification":
                        OTBEntry_LT.SetRange("Price Range", PlanCube_LT."Index 4");   //### Preislage
                    Database::"BET FN Main Waregroup":
                        OTBEntry_LT.SetRange("Main Waregroup", PlanCube_LT."Index 4");    //### HWG
                    Database::"BET FN Location Group":
                        OTBEntry_LT.SetRange("Location Group", PlanCube_LT."Index 4");    //### Filialgruppe

                    //### FDim:
                    Database::"BET FN Fashion Dimension 1":
                        OTBEntry_LT.SetRange(FDim1, PlanCube_LT."Index 4");   //### FDim1
                    Database::"BET FN Fashion Dimension 2":
                        OTBEntry_LT.SetRange(FDim2, PlanCube_LT."Index 4");   //### FDim2
                    Database::"BET FN Fashion Dimension 3":
                        OTBEntry_LT.SetRange(FDim3, PlanCube_LT."Index 4");   //### FDim3
                    Database::"BET FN Fashion Dimension 4":
                        OTBEntry_LT.SetRange(FDim4, PlanCube_LT."Index 4");   //### FDim4
                    Database::"BET FN Fashion Dimension 5":
                        OTBEntry_LT.SetRange(FDim5, PlanCube_LT."Index 4");   //### FDim5
                    Database::"BET FN Fashion Dimension 6":
                        OTBEntry_LT.SetRange(FDim6, PlanCube_LT."Index 4");   //### FDim6
                    Database::"BET FN Fashion Dimension 7":
                        OTBEntry_LT.SetRange(FDim7, PlanCube_LT."Index 4");   //### FDim7
                    Database::"BET FN Fashion Dimension 8":
                        OTBEntry_LT.SetRange(FDim8, PlanCube_LT."Index 4");   //### FDim8
                    Database::"BET FN Fashion Dimension 9":
                        OTBEntry_LT.SetRange(FDim9, PlanCube_LT."Index 4");   //### FDim9
                    Database::"BET FN Fashion Dimension 10":
                        OTBEntry_LT.SetRange(FDim10, PlanCube_LT."Index 4");   //### FDim10
                end;

                case PlanDocLevel_LT."Index Table No. 5" of
                    Database::"Country/Region":
                        OTBEntry_LT.SetRange("Country Code", PlanCube_LT."Index 5");   //### Land
                    Database::Location:
                        OTBEntry_LT.SetRange("Location Code", PlanCube_LT."Index 5");   //### Lagerort
                    Database::Customer:
                        OTBEntry_LT.SetRange("Customer No.", PlanCube_LT."Index 5");    //### Debitor
                    Database::Vendor:
                        OTBEntry_LT.SetRange("Vendor No.", PlanCube_LT."Index 5");    //### Kreditor
                    Database::Item:
                        OTBEntry_LT.SetRange("Item No.", PlanCube_LT."Index 5");   //### Artikel
                    Database::"Item Category":
                        OTBEntry_LT.SetRange("Item Category", PlanCube_LT."Index 5");    //### Warengruppe
                    Database::"BET FN Division":
                        OTBEntry_LT.SetRange(Division, PlanCube_LT."Index 5");   //### Abteilung
                    Database::"BET FN Brand":
                        OTBEntry_LT.SetRange(Brand, PlanCube_LT."Index 5");   //### Marke
                    Database::"BET FN Agent":
                        OTBEntry_LT.SetRange(Agent, PlanCube_LT."Index 5");   //### Vertreter
                    Database::"BET FN Price Classification":
                        OTBEntry_LT.SetRange("Price Range", PlanCube_LT."Index 5");   //### Preislage
                    Database::"BET FN Main Waregroup":
                        OTBEntry_LT.SetRange("Main Waregroup", PlanCube_LT."Index 5");    //### HWG
                    Database::"BET FN Location Group":
                        OTBEntry_LT.SetRange("Location Group", PlanCube_LT."Index 5");    //### Filialgruppe

                    //### FDim:
                    Database::"BET FN Fashion Dimension 1":
                        OTBEntry_LT.SetRange(FDim1, PlanCube_LT."Index 5");   //### FDim1
                    Database::"BET FN Fashion Dimension 2":
                        OTBEntry_LT.SetRange(FDim2, PlanCube_LT."Index 5");   //### FDim2
                    Database::"BET FN Fashion Dimension 3":
                        OTBEntry_LT.SetRange(FDim3, PlanCube_LT."Index 5");   //### FDim3
                    Database::"BET FN Fashion Dimension 4":
                        OTBEntry_LT.SetRange(FDim4, PlanCube_LT."Index 5");   //### FDim4
                    Database::"BET FN Fashion Dimension 5":
                        OTBEntry_LT.SetRange(FDim5, PlanCube_LT."Index 5");   //### FDim5
                    Database::"BET FN Fashion Dimension 6":
                        OTBEntry_LT.SetRange(FDim6, PlanCube_LT."Index 5");   //### FDim6
                    Database::"BET FN Fashion Dimension 7":
                        OTBEntry_LT.SetRange(FDim7, PlanCube_LT."Index 5");   //### FDim7
                    Database::"BET FN Fashion Dimension 8":
                        OTBEntry_LT.SetRange(FDim8, PlanCube_LT."Index 5");   //### FDim8
                    Database::"BET FN Fashion Dimension 9":
                        OTBEntry_LT.SetRange(FDim9, PlanCube_LT."Index 5");   //### FDim9
                    Database::"BET FN Fashion Dimension 10":
                        OTBEntry_LT.SetRange(FDim10, PlanCube_LT."Index 5");   //### FDim10
                end;

                case PlanDocLevel_LT."Index Table No. 6" of
                    Database::"Country/Region":
                        OTBEntry_LT.SetRange("Country Code", PlanCube_LT."Index 6");   //### Land
                    Database::Location:
                        OTBEntry_LT.SetRange("Location Code", PlanCube_LT."Index 6");   //### Lagerort
                    Database::Customer:
                        OTBEntry_LT.SetRange("Customer No.", PlanCube_LT."Index 6");    //### Debitor
                    Database::Vendor:
                        OTBEntry_LT.SetRange("Vendor No.", PlanCube_LT."Index 6");    //### Kreditor
                    Database::Item:
                        OTBEntry_LT.SetRange("Item No.", PlanCube_LT."Index 6");   //### Artikel
                    Database::"Item Category":
                        OTBEntry_LT.SetRange("Item Category", PlanCube_LT."Index 6");    //### Warengruppe
                    Database::"BET FN Division":
                        OTBEntry_LT.SetRange(Division, PlanCube_LT."Index 6");   //### Abteilung
                    Database::"BET FN Brand":
                        OTBEntry_LT.SetRange(Brand, PlanCube_LT."Index 6");   //### Marke
                    Database::"BET FN Agent":
                        OTBEntry_LT.SetRange(Agent, PlanCube_LT."Index 6");   //### Vertreter
                    Database::"BET FN Price Classification":
                        OTBEntry_LT.SetRange("Price Range", PlanCube_LT."Index 6");   //### Preislage
                    Database::"BET FN Main Waregroup":
                        OTBEntry_LT.SetRange("Main Waregroup", PlanCube_LT."Index 6");    //### HWG
                    Database::"BET FN Location Group":
                        OTBEntry_LT.SetRange("Location Group", PlanCube_LT."Index 6");    //### Filialgruppe

                    //### FDim:
                    Database::"BET FN Fashion Dimension 1":
                        OTBEntry_LT.SetRange(FDim1, PlanCube_LT."Index 6");   //### FDim1
                    Database::"BET FN Fashion Dimension 2":
                        OTBEntry_LT.SetRange(FDim2, PlanCube_LT."Index 6");   //### FDim2
                    Database::"BET FN Fashion Dimension 3":
                        OTBEntry_LT.SetRange(FDim3, PlanCube_LT."Index 6");   //### FDim3
                    Database::"BET FN Fashion Dimension 4":
                        OTBEntry_LT.SetRange(FDim4, PlanCube_LT."Index 6");   //### FDim4
                    Database::"BET FN Fashion Dimension 5":
                        OTBEntry_LT.SetRange(FDim5, PlanCube_LT."Index 6");   //### FDim5
                    Database::"BET FN Fashion Dimension 6":
                        OTBEntry_LT.SetRange(FDim6, PlanCube_LT."Index 6");   //### FDim6
                    Database::"BET FN Fashion Dimension 7":
                        OTBEntry_LT.SetRange(FDim7, PlanCube_LT."Index 6");   //### FDim7
                    Database::"BET FN Fashion Dimension 8":
                        OTBEntry_LT.SetRange(FDim8, PlanCube_LT."Index 6");   //### FDim8
                    Database::"BET FN Fashion Dimension 9":
                        OTBEntry_LT.SetRange(FDim9, PlanCube_LT."Index 6");   //### FDim9
                    Database::"BET FN Fashion Dimension 10":
                        OTBEntry_LT.SetRange(FDim10, PlanCube_LT."Index 6");   //### FDim10
                end;

                if not OTBEntry_LT.IsEmpty() then begin
                    OTBEntry_LT.CalcSums(
                                          "Plan Sales Amount",
                                          "Plan Sales Amount Net",
                                          "Plan Sal. Am. Discount",
                                          "Plan Discount Net",
                                          "Plan Sales Init. Inv.",
                                          "Plan Sales Closing Inv.",
                                          "Plan Gross Sales Pr. Reduction",
                                          "Plan Sales Am. Purchase",
                                          "Plan Qty. Sale",
                                          "Plan Qty. Init. Inv.",
                                          "Plan Qty. Closing Inv."
                                        );

                    OTBEntry_LT.CalcSums(
                                          "Plan Qty. Purchase",
                                          "Plan Cost of Sales",
                                          "Plan Cost Init. Inv.",
                                          "Plan Cost Closing Inv.",
                                          "Plan Cost Am. Purchase",
                                          "Plan Purch. Limit 1",
                                          "Plan Purch. Limit 2",
                                          "Plan Purch. Limit 3",
                                          "Plan Purch. Limit 4",
                                          "Plan Purch. Limit 5"
                                         );

                    //### Planwerte nur beim ersten Befüllen aktualisieren (manuelle Werte werten später NICHT aktualisiert):
                    if FirstImport_P then begin
                        PlanCube_LT."Plan Sales Amount" := OTBEntry_LT."Plan Sales Amount";
                        PlanCube_LT."Plan Sales Amount Net" := OTBEntry_LT."Plan Sales Amount Net";
                        PlanCube_LT."Plan Sal. Am. Discount" := OTBEntry_LT."Plan Sal. Am. Discount";
                        PlanCube_LT."Plan Discount Net" := OTBEntry_LT."Plan Discount Net";
                        PlanCube_LT."Plan Sales Init. Inv." := OTBEntry_LT."Plan Sales Init. Inv.";
                        PlanCube_LT."Plan Sales Closing Inv." := OTBEntry_LT."Plan Sales Closing Inv.";
                        PlanCube_LT."Plan Gross Sales Pr. Reduction" := OTBEntry_LT."Plan Gross Sales Pr. Reduction";
                        PlanCube_LT."Plan Sales Am. Purchase" := OTBEntry_LT."Plan Sales Am. Purchase";

                        PlanCube_LT."Plan Qty. Sale" := OTBEntry_LT."Plan Qty. Sale";
                        PlanCube_LT."Plan Qty. Init. Inv." := OTBEntry_LT."Plan Qty. Init. Inv.";
                        PlanCube_LT."Plan Qty. Closing Inv." := OTBEntry_LT."Plan Qty. Closing Inv.";
                        PlanCube_LT."Plan Qty. Purchase" := OTBEntry_LT."Plan Qty. Purchase";

                        PlanCube_LT."Plan Cost of Sales" := OTBEntry_LT."Plan Cost of Sales";
                        PlanCube_LT."Plan Cost Init. Inv." := OTBEntry_LT."Plan Cost Init. Inv.";
                        PlanCube_LT."Plan Cost Closing Inv." := OTBEntry_LT."Plan Cost Closing Inv.";
                        PlanCube_LT."Plan Cost Am. Purchase" := OTBEntry_LT."Plan Cost Am. Purchase";
                        PlanCube_LT."Plan Purch. Limit 1" := OTBEntry_LT."Plan Purch. Limit 1";
                        PlanCube_LT."Plan Purch. Limit 2" := OTBEntry_LT."Plan Purch. Limit 2";
                        PlanCube_LT."Plan Purch. Limit 3" := OTBEntry_LT."Plan Purch. Limit 3";
                        PlanCube_LT."Plan Purch. Limit 4" := OTBEntry_LT."Plan Purch. Limit 4";
                        PlanCube_LT."Plan Purch. Limit 5" := OTBEntry_LT."Plan Purch. Limit 5";
                    end;

                    //### Vorgabefelder immer bei Aufruf der Funktion füllen:
                    PlanCube_LT."Plan Target Sales Amount" := OTBEntry_LT."Plan Sales Amount";
                    PlanCube_LT."Plan Target Sales Am. Net" := OTBEntry_LT."Plan Sales Amount Net";
                    PlanCube_LT."Plan Target Discount" := OTBEntry_LT."Plan Sal. Am. Discount";
                    PlanCube_LT."Plan Target Discount Net" := OTBEntry_LT."Plan Discount Net";
                    PlanCube_LT."Plan Target Sales Init. Inv." := OTBEntry_LT."Plan Sales Init. Inv.";
                    PlanCube_LT."Plan Target Sales Closing Inv." := OTBEntry_LT."Plan Sales Closing Inv.";
                    PlanCube_LT."Plan Target G.S.P. Reduction" := OTBEntry_LT."Plan Gross Sales Pr. Reduction";
                    PlanCube_LT."Plan Target Sal. Am. Purch." := OTBEntry_LT."Plan Sales Am. Purchase";
                    PlanCube_LT."Plan Target Qty. Sale" := OTBEntry_LT."Plan Qty. Sale";
                    PlanCube_LT."Plan Target Qty. Init. Inv." := OTBEntry_LT."Plan Qty. Init. Inv.";
                    PlanCube_LT."Plan Target Qty. Closing Inv." := OTBEntry_LT."Plan Qty. Closing Inv.";
                    PlanCube_LT."Plan Target Qty. Purchase" := OTBEntry_LT."Plan Qty. Purchase";
                    PlanCube_LT."Plan Target Cost of Sales" := OTBEntry_LT."Plan Cost of Sales";
                    PlanCube_LT."Plan Target Cost Init. Inv." := OTBEntry_LT."Plan Cost Init. Inv.";
                    PlanCube_LT."Plan Target Cost Closing Inv." := OTBEntry_LT."Plan Cost Closing Inv.";
                    PlanCube_LT."Plan Target Cost Am. Purch." := OTBEntry_LT."Plan Cost Am. Purchase";
                    PlanCube_LT."Plan Target Purch. Limit 1" := OTBEntry_LT."Plan Purch. Limit 1";
                    PlanCube_LT."Plan Target Purch. Limit 2" := OTBEntry_LT."Plan Purch. Limit 2";
                    PlanCube_LT."Plan Target Purch. Limit 3" := OTBEntry_LT."Plan Purch. Limit 3";
                    PlanCube_LT."Plan Target Purch. Limit 4" := OTBEntry_LT."Plan Purch. Limit 4";
                    PlanCube_LT."Plan Target Purch. Limit 5" := OTBEntry_LT."Plan Purch. Limit 5";

                    PlanCube_LT."Time-Stamp" := datetime1_L;
                    PlanCube_LT.Modify();
                end;
            until PlanCube_LT.Next() = 0;

            //### Zeitstempel Beleg:
            PlanDoc_PT."Timestamp Planning Values" := datetime1_L;
            PlanDoc_PT.Modify();

            //### Zeitstempel Belegebenen:
            PlanDocLevel_LT.Reset();
            PlanDocLevel_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");
            PlanDocLevel_LT.ModifyAll("Timestamp Planning Values", datetime1_L);

            Window_L.Close();
        end;
    end;

    /// <summary>
    /// GetFilterNo.
    /// </summary>
    /// <param name="PlanLevel_PT">Record "BET FN Planning Level".</param>
    /// <returns>Return value of type Integer.</returns>
    procedure GetFilterNo(PlanLevel_PT: Record "BET FN Planning Level"): Integer
    begin
        //### Funktion gibt für eine Planungsebene (allgemein, nicht belegbezogen)
        //### die Feldnummer des entsprechenden Flowfilters zurück

        case PlanLevel_PT."Index Table No." of
            Database::"Country/Region":
                exit(13);   //### Land
            Database::Location:
                exit(7);    //### Filiale
            Database::Customer:
                exit(69);   //### Debitor
            Database::Vendor:
                exit(10);   //### Kreditor
            Database::"Item Category":
                exit(8);    //### WG
            Database::"BET FN Main Waregroup":
                exit(24);   //### HWG
            Database::"BET FN Division":
                exit(23);   //### Abteilung
            Database::"BET FN Brand":
                exit(25);   //### Marke
            Database::"BET FN Agent":
                exit(67);   //### Vertreter
            Database::"BET FN Location Group":
                exit(9);    //### Lagerortgruppe
            else
                exit(0);
        end;
    end;

    /// <summary>
    /// GetDescriptionOTB.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetDescriptionOTB(): Text
    var
        ControlDocumentLbl: Label 'Control Document';
    begin
        //### allgemeingültige Beschreibung 'Kontrollbeleg'
        exit(ControlDocumentLbl);
    end;

    /// <summary>
    /// UpdateControlDocComplete.
    /// </summary>
    /// <param name="PlanDoc_RT">VAR Record "BET FN Planning Document".</param>
    procedure UpdateControlDocComplete(var PlanDoc_RT: Record "BET FN Planning Document")
    var
        PurchaseStatisticMgmt_LC: Codeunit "BET FN Purch Stats Entrs Mgt";
    begin
        //### komplette Aktualisierung des Kontrollbeleges (Ist-Werte, Plan/Ist, Freies Limit, Hochrehcnung Bestand)
        //### 1. RefCube: Berechnung der Ist-Werte (nur RefCube, die Viewzeilen werden später komplett aktualisiert)
        //### 2. PlanCube: freigegebene Planwerte aus Planungsposten erneut importieren (in Vorgabefelder!)
        //###              --> VORERST WEGLASSEN (problematisch wegen eingegebener Planzahlen im Kontrollbeleg...)
        //### 3. PlanCube: Markierung der Zeilen als Plan/Ist; gleichzeitig befüllen der Planfelder mit Ist-Werten (vergangene Monate)
        //###    oder Planvorgabewerten (zukünftige Monate)
        //### 4. PlanView: komplette Aktualisierung (Planwerte + Ist-Werte) und Markierung der Zeilen als Ist/Plan

        if PlanDoc_RT."Document Type" <> PlanDoc_RT."Document Type"::"Control Document" then
            exit;

        //### Aktualisierung Orderstatistik für Planung (per SQL über Einkaufszeilen):
        PurchaseStatisticMgmt_LC.Run();

        //### 1. IST-Werte aktualisieren:
        CalcActualValues(PlanDoc_RT, true);   //### View MUSS mit berechnet werden !!!  (WARUM ??)

        //### 2. Planvorgaben laden:
        //ImportFromPlanningEntries(ControlDoc_LT);     --> nicht automatisch Planwerte nachladen!

        //### 3. Markierung aller IST/Plan:
        UpdatePlanningValueCubeComplete(PlanDoc_RT);


        //### 4. Aktualisierung PlanView:
        UpdatePlanningViewComplete(PlanDoc_RT);

        //### noch Zeitstempel der Aktualisierung auf Beleg:
        PlanDoc_RT."Last Update Control Doc." := CurrentDateTime();
        PlanDoc_RT.Modify();
    end;

    /// <summary>
    /// CalcActualValues.
    /// </summary>
    /// <param name="PlanDoc_PT">Record "BET FN Planning Document".</param>
    /// <param name="UpdateView_P">Boolean.</param>
    procedure CalcActualValues(PlanDoc_PT: Record "BET FN Planning Document"; UpdateView_P: Boolean)
    var
        DateRef_LT: Record "BET FN Planning Document D Ref";
        TempDateRef_LTT: Record "BET FN Planning Document D Ref" temporary;
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        PlanLevel_LT: Record "BET FN Planning Level";
        PlanSetup_LT: Record "BET FN Planning Setup";
        PlanStat_LT: Record "BET FN Planning Statistic";
        RefCube_LT: Record "BET FN Reference Value Cube";
        Date_LT: Record Date;
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        IndexFilterCode_L: Code[20];
        Window_L: Dialog;
        i_L: Integer;
        total_L: Integer;
        CalculateActualValuesTxt: Label 'Calculate actual values...\@1@@@@@@@@@@@@@@@@@@@@@@@@@';
        SeasonFilter_L: Text[250];
        Filtertext_L: Text[1024];
        FilterWithoutDate_L: Text[1024];
    begin
        //### Berechnung der IST-Werte
        PlanSetup_LT.Get();

        if PlanDoc_PT."Document Type" <> PlanDoc_PT."Document Type"::"Control Document" then
            exit;

        //### DateRef-Tabelle temporär (Performance)
        TempDateRef_LTT.Reset();
        TempDateRef_LTT.DeleteAll();
        DateRef_LT.Reset();
        DateRef_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");
        if DateRef_LT.FindSet() then
            repeat
                TempDateRef_LTT.Init();
                TempDateRef_LTT.TransferFields(DateRef_LT);
                TempDateRef_LTT.Insert();
            until DateRef_LT.Next() = 0;



        //### künftige Saisons nicht mit beachten:
        if PlanSetup_LT."No Future Seasons" and (PlanDoc_PT."Planning Season" <> '') then
            SeasonFilter_L := '..' + PlanDoc_PT."Planning Season";


        TempDateRef_LTT.Reset();
        TempDateRef_LTT.SetRange("Planning Document No.", PlanDoc_PT."No.");
        TempDateRef_LTT.FindFirst();
        TempDateRef_LTT.FindLast();


        RefCube_LT.Reset();
        RefCube_LT.SetCurrentKey("Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        RefCube_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");

        total_L := RefCube_LT.Count();
        i_L := 0;

        if RefCube_LT.FindSet(true) then begin
            Filtertext_L := '';

            Window_L.Open(CalculateActualValuesTxt);

            RecRef_L.Open(Database::"BET FN Planning Statistic");

            //### erst RefCube durchlaufen und Summen (VK, EK, Menge) berechnen:
            TempDateRef_LTT.Reset();
            TempDateRef_LTT.SetRange("Planning Document No.", PlanDoc_PT."No.");

            //### Saison filtern:
            //FashStatEntry_LT.SetFilter(Season, SeasonFilter_L);

            PlanDocLevel_LT.Reset();
            PlanDocLevel_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");
            PlanDocLevel_LT.SetRange("Path End", true);   //### unterste Ebene
            PlanDocLevel_LT.FindFirst();

            repeat
                if i_L mod 100 = 0 then
                    Window_L.Update(1, Round(i_L / total_L * 9999, 1));
                i_L += 1;

                //### Filter zurücksetzen:
                Filtertext_L := '';

                //### Saison:
                if SeasonFilter_L <> '' then begin
                    FieldRef_L := RecRef_L.Field(11);
                    Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + SeasonFilter_L + '),';
                end;

                //###############
                //### Index 1 ###
                if PlanLevel_LT.Get(PlanDocLevel_LT."Index Code 1") then begin
                    FieldRef_L := RecRef_L.Field(PlanLevel_LT."Planning Statistic Field");
                    if RefCube_LT."Index 1" <> '' then begin
                        IndexFilterCode_L := RefCube_LT."Index 1";
                        Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + IndexFilterCode_L + '),';
                    end;
                end;

                //###############
                //### Index 2 ###
                if PlanLevel_LT.Get(PlanDocLevel_LT."Index Code 2") then begin
                    FieldRef_L := RecRef_L.Field(PlanLevel_LT."Planning Statistic Field");
                    if RefCube_LT."Index 2" <> '' then begin
                        IndexFilterCode_L := RefCube_LT."Index 2";
                        Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + IndexFilterCode_L + '),';
                    end;
                end;

                //###############
                //### Index 3 ###
                if PlanLevel_LT.Get(PlanDocLevel_LT."Index Code 3") then begin
                    FieldRef_L := RecRef_L.Field(PlanLevel_LT."Planning Statistic Field");
                    if RefCube_LT."Index 3" <> '' then begin
                        IndexFilterCode_L := RefCube_LT."Index 3";
                        Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + IndexFilterCode_L + '),';
                    end;
                end;

                //###############
                //### Index 4 ###
                if PlanLevel_LT.Get(PlanDocLevel_LT."Index Code 4") then begin
                    FieldRef_L := RecRef_L.Field(PlanLevel_LT."Planning Statistic Field");
                    if RefCube_LT."Index 4" <> '' then begin
                        IndexFilterCode_L := RefCube_LT."Index 4";
                        Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + IndexFilterCode_L + '),';
                    end;
                end;

                //###############
                //### Index 5 ###
                if PlanLevel_LT.Get(PlanDocLevel_LT."Index Code 5") then begin
                    FieldRef_L := RecRef_L.Field(PlanLevel_LT."Planning Statistic Field");
                    if RefCube_LT."Index 5" <> '' then begin
                        IndexFilterCode_L := RefCube_LT."Index 5";
                        Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + IndexFilterCode_L + '),';
                    end;
                end;

                //###############
                //### Index 6 ###
                if PlanLevel_LT.Get(PlanDocLevel_LT."Index Code 6") then begin
                    FieldRef_L := RecRef_L.Field(PlanLevel_LT."Planning Statistic Field");
                    if RefCube_LT."Index 6" <> '' then begin
                        IndexFilterCode_L := RefCube_LT."Index 6";
                        Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + IndexFilterCode_L + '),';
                    end;
                end;

                FilterWithoutDate_L := Filtertext_L;

                //### Datum filtern:
                TempDateRef_LTT.Reset();
                TempDateRef_LTT.SetRange("Reference Date", RefCube_LT.Date);
                if TempDateRef_LTT.FindFirst() then begin
                    FieldRef_L := RecRef_L.Field(2);

                    Date_LT.Reset();
                    Date_LT.SetRange("Period Type", PlanDoc_PT."Date Unit");
                    Date_LT.SetRange("Period Start", TempDateRef_LTT.Date);
                    if Date_LT.FindFirst() then
                        Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + Format(Date_LT."Period Start") + '..'
                                           + Format(NormalDate(Date_LT."Period End")) + ')';
                end;

                Filtertext_L := DelChr(Filtertext_L, '>', ',');
                RecRef_L.SetView('WHERE(' + Filtertext_L + ')');


                //### VK-Werte:
                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Sale Value"));       //### VK Umsatz
                FieldRef_L.CalcField();
                RefCube_LT."Actual Sales Amount" := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Sale Value Net"));       //### VK Umsatz (netto)
                FieldRef_L.CalcField();
                RefCube_LT."Actual Sales Amount Net" := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE G.S.P. Reduction"));       //### VK Abschrift
                FieldRef_L.CalcField();
                RefCube_LT."Actual Gross Sales Pr. Red." := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Gross Discount"));       //### VK Rabatte/Preisänderungen
                FieldRef_L.CalcField();
                RefCube_LT."Actual Sal. Am. Discount" := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Discount Net"));       //### VK Rabatte/Preisänderungen (netto)
                FieldRef_L.CalcField();
                RefCube_LT."Actual Discount Net" := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Purchase Value"));       //### VK Einkauf
                FieldRef_L.CalcField();
                RefCube_LT."Actual Sales Am. Purchase" := FieldRef_L.Value();


                //### EK-Werte:
                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Sale Value (Cost)"));       //### EK Umsatz
                FieldRef_L.CalcField();
                RefCube_LT."Actual Cost of Sales" := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Purchase Value (Cost)"));       //### EK Einkauf
                FieldRef_L.CalcField();
                RefCube_LT."Actual Cost Am. Purchase" := FieldRef_L.Value();


                //### Mengen:
                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Sale Quantity"));       //### Menge Umsatz
                FieldRef_L.CalcField();
                RefCube_LT."Actual Qty. Sale" := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Purchase Quantity"));       //### Menge Einkauf
                FieldRef_L.CalcField();
                RefCube_LT."Actual Qty. Purchase" := FieldRef_L.Value();



                //############################
                //### OFFENE BESTELLUNGEN: ###
                //############################

                //### Berechnung der Orders über Orderstatistik
                Filtertext_L := FilterWithoutDate_L;    //### Filter zurücksetzen
                FieldRef_L := RecRef_L.Field(2);

                //### beim Berechnen der offenen Bestellungen/Restorderwerte werden 3 Fälle unterschieden (siehe Excel "OTB-Beleg")
                //### Fall 1 und 2: akt. Datum liegt vor oder in erstem Monat der Planungsperiode:
                //###  - erster Monat: = Summe aus erstem Monat und den 6 vergangenen Monaten
                //###  - andere Monate: jeweils Start bis Ende des Monats
                if CalcDate('<-CM>', WorkDate()) <= PlanDoc_PT."Start Date" then begin
                    if RefCube_LT."First Month" then
                        //PurchStat_LT.SetRange("Expected Receipt Date", CALCDATE('<-6M>', PlanDoc_PT."Start Date"), CALCDATE('<+CM>', PlanDoc_PT."Start Date"));
                        Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER('
                                        + Format(CalcDate('<' + Format(PlanSetup_LT."Dateformula Outst. Orders") + '>', TempDateRef_LTT.Date)) + '..'
                                        + Format(CalcDate('<+CM>', TempDateRef_LTT.Date)) + ')'
                    else
                        //PurchStat_LT.SetRange("Expected Receipt Date", CALCDATE('<-CM>', TempDateRef_LTT.Date), CALCDATE('<+CM>', TempDateRef_LTT.Date));
                        Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + Format(TempDateRef_LTT.Date) + '..' + Format(CalcDate('<+CM>', TempDateRef_LTT.Date)) + ')';

                    //PurchStat_LT.CalcSums("Net Outstanding Amount (LCY)", "Outstanding Quantity", "Outst. Gross Sales Amt. (LCY)");
                    //RefCube_LT."Purch. Order Outst. Amt. Net." := PurchStat_LT."Net Outstanding Amount (LCY)";
                    //RefCube_LT."Purch. Order Outst. Amt." := PurchStat_LT."Outst. Gross Sales Amt. (LCY)";
                    //RefCube_LT."Purch. Order Outst. Qty." := PurchStat_LT."Outstanding Quantity";
                    Filtertext_L := DelChr(Filtertext_L, '>', ',');
                    RecRef_L.SetView('WHERE(' + Filtertext_L + ')');

                    FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("PSE Outstanding Qty."));     //### Restbestellmenge
                    FieldRef_L.CalcField();
                    RefCube_LT."Purch. Order Outst. Qty." := FieldRef_L.Value();

                    FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("PSE Outst. Gross Sal. Amt."));    //### Restbestellbetrag VK
                    FieldRef_L.CalcField();
                    RefCube_LT."Purch. Order Outst. Amt." := FieldRef_L.Value();

                    FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("PSE Outstanding Amount"));                //### Restbestellbetrag EK
                    FieldRef_L.CalcField();
                    RefCube_LT."Purch. Order Outst. Amt. Net." := FieldRef_L.Value();
                end else
                    //### Fall 3: Planungsperiode ist bereits weiter fortgeschritten
                    //### alle vergangenen Monate sind 0:
                    if CalcDate('<-CM>', WorkDate()) > TempDateRef_LTT.Date then begin
                        RefCube_LT."Purch. Order Outst. Amt. Net." := 0;
                        RefCube_LT."Purch. Order Outst. Amt." := 0;
                        RefCube_LT."Purch. Order Outst. Qty." := 0;
                    end else begin
                        //### aktueller Monat:
                        if CalcDate('<-CM>', WorkDate()) = TempDateRef_LTT.Date then
                            //PurchStat_LT.SetRange("Expected Receipt Date", CALCDATE('<-6M>', TempDateRef_LTT.Date), CALCDATE('<+CM>', TempDateRef_LTT.Date));
                            Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER('
                                            + Format(CalcDate('<' + Format(PlanSetup_LT."Dateformula Outst. Orders") + '>', TempDateRef_LTT.Date)) + '..'
                                            + Format(CalcDate('<+CM>', TempDateRef_LTT.Date)) + ')'
                        else
                            //### zukünftige Monate:
                            //PurchStat_LT.SetRange("Expected Receipt Date", CALCDATE('<-CM>', TempDateRef_LTT.Date), CALCDATE('<+CM>', TempDateRef_LTT.Date));
                            Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + Format(TempDateRef_LTT.Date) + '..' + Format(CalcDate('<+CM>', TempDateRef_LTT.Date)) + ')';

                        Filtertext_L := DelChr(Filtertext_L, '>', ',');
                        RecRef_L.SetView('WHERE(' + Filtertext_L + ')');

                        FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("PSE Outstanding Qty."));     //### Restbestellmenge
                        FieldRef_L.CalcField();
                        RefCube_LT."Purch. Order Outst. Qty." := FieldRef_L.Value();

                        FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("PSE Outst. Gross Sal. Amt."));    //### Restbestellbetrag VK
                        FieldRef_L.CalcField();
                        RefCube_LT."Purch. Order Outst. Amt." := FieldRef_L.Value();

                        FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("PSE Outstanding Amount"));                //### Restbestellbetrag EK
                        FieldRef_L.CalcField();
                        RefCube_LT."Purch. Order Outst. Amt. Net." := FieldRef_L.Value();
                    end;



                //################
                //### BESTAND: ###
                //################

                //### Datum filtern:
                TempDateRef_LTT.SetRange("Reference Date", RefCube_LT.Date);
                TempDateRef_LTT.FindFirst();

                FieldRef_L := RecRef_L.Field(2);      //### Datum

                //if RefCube_LT."First Month" then begin
                //### AB berechnen:
                Filtertext_L := FilterWithoutDate_L;    //### Filter zurücksetzen
                Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + '..' + Format(CalcDate('<-CM -1D>', TempDateRef_LTT.Date)) + ')';
                Filtertext_L := DelChr(Filtertext_L, '>', ',');
                RecRef_L.SetView('WHERE(' + Filtertext_L + ')');

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Inventory Quantity"));      //### Menge Bestand
                FieldRef_L.CalcField();
                RefCube_LT."Actual Qty. Init. Inv." := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Inventory Value"));         //### VK Bestand
                FieldRef_L.CalcField();
                RefCube_LT."Actual Sales Init. Inv." := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Inventory Value (Cost)"));  //### EK Bestand
                FieldRef_L.CalcField();
                RefCube_LT."Actual Cost Init. Inv." := FieldRef_L.Value();


                //### EB berechnen:
                FieldRef_L := RecRef_L.Field(2);    //### Datum
                Filtertext_L := FilterWithoutDate_L;
                Filtertext_L := Filtertext_L + FieldRef_L.Caption() + '=FILTER(' + '..' + Format(CalcDate('<+CM>', TempDateRef_LTT.Date)) + ')';
                Filtertext_L := DelChr(Filtertext_L, '>', ',');
                RecRef_L.SetView('WHERE(' + Filtertext_L + ')');

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Inventory Quantity"));      //### Menge Bestand
                FieldRef_L.CalcField();
                RefCube_LT."Actual Qty. Closing Inv." := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Inventory Value"));         //### VK Bestand
                FieldRef_L.CalcField();
                RefCube_LT."Actual Sales Closing Inv." := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(PlanStat_LT.FieldNo("FSE Inventory Value (Cost)"));  //### EK Bestand
                FieldRef_L.CalcField();
                RefCube_LT."Actual Cost Closing Inv." := FieldRef_L.Value();

                //### AB+EB ab Folgemonat des akt. Monats auf 0 setzen:
                if TempDateRef_LTT.Date > CalcDate('<-CM>', WorkDate()) then begin
                    RefCube_LT."Actual Qty. Init. Inv." := 0;
                    RefCube_LT."Actual Sales Init. Inv." := 0;
                    RefCube_LT."Actual Cost Init. Inv." := 0;
                    RefCube_LT."Actual Qty. Closing Inv." := 0;
                    RefCube_LT."Actual Sales Closing Inv." := 0;
                    RefCube_LT."Actual Cost Closing Inv." := 0;
                end;

                RefCube_LT.Modify();
            until RefCube_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// UpdatePlanningValueCubeComplete.
    /// </summary>
    /// <param name="PlanDoc_PT">Record "BET FN Planning Document".</param>
    procedure UpdatePlanningValueCubeComplete(PlanDoc_PT: Record "BET FN Planning Document")
    var
        PlanCube_LT: Record "BET FN Planning Value Cube";
        RefCube_LT: Record "BET FN Reference Value Cube";
        Date_LT: Record Date;
        ProjCostClosingInv_L: Decimal;
        ProjQtyClosingInv_L: Decimal;
        ProjSalesClosingInv_L: Decimal;
        RestDays_L: Decimal;
        TotalDays_L: Decimal;
    begin
        //### Definition der PlanCubezeilen als Ist- oder Planzeilen + befüllen der entsprechenden Werte aus RefCube (Ist) oder Planvorgaben (Plan)

        PlanCube_LT.Reset();
        PlanCube_LT.SetCurrentKey("Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        PlanCube_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");
        if PlanCube_LT.FindSet(true) then
            repeat
                //#######################################################################################
                //### Vergangene Monate: Hochrechnungsfelder mit Ist-Werten füllen + Zeilen fixieren
                if PlanCube_LT.Date < CalcDate('<-CM>', WorkDate()) then begin
                    PlanCube_LT."Line Type" := PlanCube_LT."Line Type"::Actual;
                    PlanCube_LT.Fixed := true;

                    //### Hochrechnungsfelder mit Ist-Werten befüllen:
                    RefCube_LT.Get(PlanCube_LT."Entry No.");
                    PlanCube_LT."Proj. Sales Closing Inv." := RefCube_LT."Actual Sales Closing Inv.";
                    PlanCube_LT."Proj. Cost Closing Inv." := RefCube_LT."Actual Cost Closing Inv.";
                    PlanCube_LT."Proj. Qty. Closing Inv." := RefCube_LT."Actual Qty. Closing Inv.";
                    PlanCube_LT."Proj. Sales Amount" := RefCube_LT."Actual Sales Amount";

                    ProjSalesClosingInv_L := PlanCube_LT."Proj. Sales Closing Inv.";
                    ProjCostClosingInv_L := PlanCube_LT."Proj. Cost Closing Inv.";
                    ProjQtyClosingInv_L := PlanCube_LT."Proj. Qty. Closing Inv.";

                    //### Freies Limit:
                    PlanCube_LT."Free Purchase Limit" := 0;
                end;


                //#######################################################################################
                //### aktueller Monat: wird als Ist-Monat betrachtet
                if PlanCube_LT.Date = CalcDate('<-CM>', WorkDate()) then begin
                    PlanCube_LT."Line Type" := PlanCube_LT."Line Type"::Actual;
                    PlanCube_LT.Fixed := true;

                    RefCube_LT.Get(PlanCube_LT."Entry No.");

                    //### anteiligen Planumsatz der restlichen Tage und bisherigen Ist-Umsatz addieren:
                    //### Gesamtanzahl Tage;:
                    Date_LT.Reset();
                    Date_LT.SetRange("Period Type", Date_LT."Period Type"::Date);
                    Date_LT.SetRange("Period Start", CalcDate('<-CM>', WorkDate()), CalcDate('<+CM>', WorkDate()));
                    TotalDays_L := Date_LT.Count();

                    //### Anzahl verbleibende Tage im Monat:
                    Date_LT.SetRange("Period Start", WorkDate(), CalcDate('<+CM>', WorkDate()));
                    RestDays_L := Date_LT.Count();

                    PlanCube_LT."Proj. Sales Amount" := RefCube_LT."Actual Sales Amount" + (RestDays_L / TotalDays_L * PlanCube_LT."Plan Sales Amount");


                    //### Berechnung Endbestand VK: EB = AB - U - A - R + Orders
                    //PlanCube_LT."Proj. Sales Closing Inv." := RefCube_LT."Actual Sales Closing Inv.";
                    PlanCube_LT."Proj. Sales Closing Inv." := ProjSalesClosingInv_L
                                                              - PlanCube_LT."Plan Sales Amount"
                                                              - PlanCube_LT."Plan Gross Sales Pr. Reduction"
                                                              - PlanCube_LT."Plan Sal. Am. Discount"
                                                              + RefCube_LT."Purch. Order Outst. Amt."
                                                              + RefCube_LT."Actual Sales Am. Purchase";   //### im aktuellen Monat Ist-WE mit hinzufügen!

                    //### Endbestand EK:
                    //PlanCube_LT."Proj. Cost Closing Inv." := RefCube_LT."Actual Cost Closing Inv.";
                    PlanCube_LT."Proj. Cost Closing Inv." := ProjCostClosingInv_L
                                                             - PlanCube_LT."Plan Cost of Sales"
                                                             + RefCube_LT."Purch. Order Outst. Amt. Net."
                                                             + RefCube_LT."Actual Cost Am. Purchase";     //### im aktuellen Monat Ist-WE mit hinzufügen!

                    //### Endbestand Menge:
                    //PlanCube_LT."Proj. Qty. Closing Inv." := RefCube_LT."Actual Qty. Closing Inv.";
                    PlanCube_LT."Proj. Qty. Closing Inv." := ProjQtyClosingInv_L
                                                             - PlanCube_LT."Plan Qty. Sale"
                                                             + RefCube_LT."Purch. Order Outst. Qty."
                                                             + RefCube_LT."Actual Qty. Purchase";         //### im aktuellen Monat Ist-WE mit hinzufügen!

                    ProjSalesClosingInv_L := PlanCube_LT."Proj. Sales Closing Inv.";
                    ProjCostClosingInv_L := PlanCube_LT."Proj. Cost Closing Inv.";
                    ProjQtyClosingInv_L := PlanCube_LT."Proj. Qty. Closing Inv.";

                    //### Freies Limit akt. Monat: = (Plan-WE - Ist-WE - offene Orders)
                    PlanCube_LT."Free Purchase Limit" := PlanCube_LT."Plan Target Cost Am. Purch."
                                                         - RefCube_LT."Actual Cost Am. Purchase"
                                                         - RefCube_LT."Purch. Order Outst. Amt. Net.";
                end;


                //#######################################################################################
                //### zukünftige Monate:
                if PlanCube_LT.Date > WorkDate() then begin
                    PlanCube_LT."Line Type" := PlanCube_LT."Line Type"::Plan;
                    PlanCube_LT.Fixed := false;

                    RefCube_LT.Get(PlanCube_LT."Entry No.");

                    //### Berechnung Endbestand VK: EB = AB - U - A - R + Orders
                    PlanCube_LT."Proj. Sales Closing Inv." := ProjSalesClosingInv_L
                                                              - PlanCube_LT."Plan Sales Amount"
                                                              - PlanCube_LT."Plan Gross Sales Pr. Reduction"
                                                              - PlanCube_LT."Plan Sal. Am. Discount"
                                                              + RefCube_LT."Purch. Order Outst. Amt.";

                    //### Endbestand EK:
                    PlanCube_LT."Proj. Cost Closing Inv." := ProjCostClosingInv_L
                                                             - PlanCube_LT."Plan Cost of Sales"
                                                             + RefCube_LT."Purch. Order Outst. Amt. Net.";

                    //### Endbestand Menge:
                    PlanCube_LT."Proj. Qty. Closing Inv." := ProjQtyClosingInv_L
                                                             - PlanCube_LT."Plan Qty. Sale"
                                                             + RefCube_LT."Purch. Order Outst. Qty.";

                    ProjSalesClosingInv_L := PlanCube_LT."Proj. Sales Closing Inv.";
                    ProjCostClosingInv_L := PlanCube_LT."Proj. Cost Closing Inv.";
                    ProjQtyClosingInv_L := PlanCube_LT."Proj. Qty. Closing Inv.";

                    //### hochger. Umsatz:
                    PlanCube_LT."Proj. Sales Amount" := PlanCube_LT."Plan Sales Amount";

                    //### Freies Limit akt. Monat: = (Plan-WE - offene Orders)
                    PlanCube_LT."Free Purchase Limit" := PlanCube_LT."Plan Target Cost Am. Purch." - RefCube_LT."Purch. Order Outst. Amt. Net.";
                end;

                PlanCube_LT.Modify();
            until PlanCube_LT.Next() = 0;
    end;

    /// <summary>
    /// UpdatePlanningViewComplete.
    /// </summary>
    /// <param name="PlanDoc_PT">Record "BET FN Planning Document".</param>
    procedure UpdatePlanningViewComplete(PlanDoc_PT: Record "BET FN Planning Document")
    var
        DateRef_LT: Record "BET FN Planning Document D Ref";
        PlanStat_LT: Record "BET FN Planning Statistic";
        PlanView_LT: Record "BET FN Planning View";
        RefEndDate_L: Date;
        RefStartDate_L: Date;
    begin
        //### alle Viewzeilen des Beleg neu berechnen (Ist-Werte, Hochrechnungswerte, freies Limit)

        //### fixieren der Ist-Monate!
        //### was passiert mit Gesamtzeilen ohne Datum? (vorerst IST. Eingabe würde Prüfung auf fixierte Werte vorraussetzen)

        PlanView_LT.Reset();
        PlanView_LT.SetCurrentKey("Planning Document No.", "Planning Document Level", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        PlanView_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");
        if PlanView_LT.FindSet(true) then begin
            PlanStat_LT.Reset();
            PlanStat_LT.SetRange("Planning Document No.", PlanView_LT."Planning Document No.");

            //### ersten und letzten Monat finden (für AB/EB-Berechnung)
            DateRef_LT.Reset();
            DateRef_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");
            DateRef_LT.FindFirst();
            RefStartDate_L := DateRef_LT."Reference Date";
            DateRef_LT.FindLast();
            RefEndDate_L := DateRef_LT."Reference Date";

            repeat
                //### vergangene Monate (+ Gesamtjahreszeilen) fixieren / akt. Monat und zukünftige bleiben offen für Planeingaben:
                PlanView_LT.Fixed := (PlanView_LT.Date < CalcDate('<-CM>', WorkDate()));

                PlanStat_LT.SetFilter("Index 1", PlanView_LT."Index 1");
                PlanStat_LT.SetFilter("Index 2", PlanView_LT."Index 2");
                PlanStat_LT.SetFilter("Index 3", PlanView_LT."Index 3");
                PlanStat_LT.SetFilter("Index 4", PlanView_LT."Index 4");
                PlanStat_LT.SetFilter("Index 5", PlanView_LT."Index 5");
                PlanStat_LT.SetFilter("Index 6", PlanView_LT."Index 6");

                //### Freies Limit:
                if PlanView_LT.Date <> 0D then
                    PlanStat_LT.SetRange(DateFilter, PlanView_LT.Date)
                else
                    PlanStat_LT.SetRange(DateFilter, PlanDoc_PT."Start Date", PlanDoc_PT."End Date");

                PlanStat_LT.CalcFields("Plan EK Freies Limit");

                PlanView_LT."Free Purchase Limit" := PlanStat_LT."Plan EK Freies Limit";


                //### Hochrechnung:
                if PlanView_LT.Date <> 0D then
                    PlanStat_LT.SetRange(DateFilter, PlanView_LT.Date)
                else
                    PlanStat_LT.SetRange(DateFilter, CalcDate('<-CM>', PlanDoc_PT."End Date"));

                PlanStat_LT.CalcFields("Proj. Sales Closing Inv."
                                      , "Proj. Cost Closing Inv."
                                      , "Proj. Qty. Closing Inv."
                                      , "Proj. Sales Amount"
                                      , "Plan EK Freies Limit"
                                      );
                PlanView_LT."Proj. Sales Closing Inv." := PlanStat_LT."Proj. Sales Closing Inv.";
                PlanView_LT."Proj. Cost Closing Inv." := PlanStat_LT."Proj. Cost Closing Inv.";
                PlanView_LT."Proj. Qty. Closing Inv." := PlanStat_LT."Proj. Qty. Closing Inv.";
                PlanView_LT."Proj. Sales Amount" := PlanStat_LT."Proj. Sales Amount";

                //### Planvorgaben:
                //PlanStat_LT.CalcFields("Plan Target Sales Amount", "Plan Target Discount", "Plan Target G.S.P. Reduction", "Plan Target Sal. Am. Purch.", "Plan Target Sales Init. Inv.");
                // --> werden beim Aktualisieren der Planzahlen mit neu geladen!


                //### Datumsfilter für RecCube:
                if PlanView_LT.Date <> 0D then begin
                    DateRef_LT.Get(PlanDoc_PT."No.", PlanView_LT.Date);
                    PlanStat_LT.SetRange(DateFilter, DateRef_LT."Reference Date");
                end else
                    PlanStat_LT.SetRange(DateFilter, PlanDoc_PT."Start Date Ref. Period", PlanDoc_PT."End Date Ref. Period");

                //### Ist-Werte:
                PlanStat_LT.CalcFields("Actual Sales Amount"
                                      //,"Actual Sales Amount Net."
                                      , "Actual Sal. Am. Discount"
                                      //,"Actual Discount Net."
                                      , "Actual Gross Sales Pr. Red."
                                      , "Actual Sales Am. Purchase"
                                      , "Actual Qty. Sale"
                                      , "Actual Qty. Purchase"
                                      , "Actual Cost of Sales"
                                      , "Actual Cost Am. Purchase"

                                      , PlanStat_LT."Vgl. EK off. Best."
                                      , "Vgl. VK off. Best."
                                      , "Vgl. Menge off. Best."
                                      );

                PlanView_LT."Actual Sales Amount" := PlanStat_LT."Actual Sales Amount";
                //PlanView_LT."Actual Sales Amount Net." := PlanStat_LT."Actual Sales Amount Net.";
                PlanView_LT."Actual Sal. Am. Discount" := PlanStat_LT."Actual Sal. Am. Discount";
                //PlanView_LT."Actual Discount Net." := PlanStat_LT."Actual Discount Net.";
                PlanView_LT."Actual Gross Sales Pr. Red." := PlanStat_LT."Actual Gross Sales Pr. Red.";
                PlanView_LT."Actual Sales Am. Purchase" := PlanStat_LT."Actual Sales Am. Purchase";
                PlanView_LT."Actual Qty. Sale" := PlanStat_LT."Actual Qty. Sale";
                PlanView_LT."Actual Qty. Purchase" := PlanStat_LT."Actual Qty. Purchase";
                PlanView_LT."Actual Cost of Sales" := PlanStat_LT."Actual Cost of Sales";
                PlanView_LT."Actual Cost Am. Purchase" := PlanStat_LT."Actual Cost Am. Purchase";

                //### offene Bestellungen:
                PlanView_LT."Purch. Order Outst. Qty." := PlanStat_LT."Vgl. Menge off. Best.";
                PlanView_LT."Purch. Order Outst. Amt." := PlanStat_LT."Vgl. VK off. Best.";
                PlanView_LT."Purch. Order Outst. Amt. Net." := PlanStat_LT."Vgl. EK off. Best.";

                //### Ist-AB:
                if PlanView_LT.Date = 0D then
                    PlanStat_LT.SetRange(DateFilter, RefStartDate_L);
                PlanStat_LT.CalcFields("Actual Sales Init. Inv."
                                      , "Actual Qty. Init. Inv."
                                      , "Actual Cost Init. Inv."
                                      );
                PlanView_LT."Actual Sales Init. Inv." := PlanStat_LT."Actual Sales Init. Inv.";
                PlanView_LT."Actual Qty. Init. Inv." := PlanStat_LT."Actual Qty. Init. Inv.";
                PlanView_LT."Actual Cost Init. Inv." := PlanStat_LT."Actual Cost Init. Inv.";

                //### Ist-EB:
                if PlanView_LT.Date = 0D then
                    PlanStat_LT.SetRange(DateFilter, RefEndDate_L);
                PlanStat_LT.CalcFields("Actual Sales Closing Inv."
                                      , "Actual Qty. Closing Inv."
                                      , "Actual Cost Closing Inv."
                                      );
                PlanView_LT."Actual Sales Closing Inv." := PlanStat_LT."Actual Sales Closing Inv.";
                PlanView_LT."Actual Qty. Closing Inv." := PlanStat_LT."Actual Qty. Closing Inv.";
                PlanView_LT."Actual Cost Closing Inv." := PlanStat_LT."Actual Cost Closing Inv.";

                PlanView_LT.Modify();
            until PlanView_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// CreateStatisticLines.
    /// </summary>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    /// <param name="Filtertext_P">array[10] of Text[250].</param>
    /// <param name="LevelCode_P">array[10] of Code[10].</param>
    /// <param name="OTBStatLine_RTT">Temporary VAR Record "BET FN OTB Statistic Line".</param>
    /// <param name="UntilReceiptDate_P">Boolean.</param>
    procedure CreateStatisticLines(PurchHeader_PT: Record "Purchase Header"; Filtertext_P: array[10] of Text[250]; LevelCode_P: array[10] of Code[10]; var OTBStatLine_RTT: Record "BET FN OTB Statistic Line" temporary; UntilReceiptDate_P: Boolean)
    var
        PlanLevel_LT: Record "BET FN Planning Level";
        PlanStat_LT: Record "BET FN Planning Statistic";
        PurchStatEntry_LT: Record "BET FN Purchase Statistic Ent";
        Season_LT: Record "BET FN Season";
        PurchLine_LT: Record "Purchase Line";
        Window_L: Dialog;
        Counter_L: Integer;
        i_L: Integer;
        total_L: Integer;
        CalculateLimitTxt: Label 'Calculate limit\@1@@@@@@@@@@@@';
        LevelDoesNotExistErr: Label 'Level %1 does not exist.', Comment = '%1';
    begin

        Season_LT.Get(PurchHeader_PT."BET FN Order Season");

        OTBStatLine_RTT.LockTable();
        OTBStatLine_RTT.Reset();
        OTBStatLine_RTT.DeleteAll();

        //### temp. Tabelle für Filter erstellen:
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.SetFilter("No.", '<>%1', '');
        if PurchLine_LT.FindSet() then
            repeat
                for i_L := 1 to 6 do
                    if LevelCode_P[i_L] <> '' then
                        if not PlanLevel_LT.Get(LevelCode_P[i_L]) then
                            Error(LevelDoesNotExistErr)
                        else
                            case PlanLevel_LT."Index Table No." of
                                Database::Location:
                                    Filtertext_P[i_L] := PurchLine_LT."Location Code";   //Filiale
                                Database::Vendor:
                                    Filtertext_P[i_L] := PurchLine_LT."Buy-from Vendor No.";  // Lieferant
                                Database::"Item Category":
                                    Filtertext_P[i_L] := PurchLine_LT."Item Category Code";   //Warengruppe = Lager
                                Database::"BET FN Division":
                                    Filtertext_P[i_L] := PurchLine_LT."BET FN Division";   //Abteilung = Lagerhauptgruppe
                                Database::"BET FN Brand":
                                    Filtertext_P[i_L] := PurchLine_LT."BET FN Brand";   //Marke
                                Database::"BET FN Season":
                                    Filtertext_P[i_L] := PurchLine_LT."BET FN Season";   //Saison
                                Database::"BET FN Main Waregroup":
                                    Filtertext_P[i_L] := PurchLine_LT."BET FN Main Waregroup";   //Hauptwarengruppe
                                Database::"BET FN PDM Setup":
                                    if Season_LT.Get(PurchLine_LT."BET FN Season") then
                                        Filtertext_P[i_L] := Format(Season_LT."Season Type");
                                Database::"BET FN Planning Ent Info Temp":
                                    Filtertext_P[i_L] := PurchLine_LT."BET FN Brand";   // Marke (Code 20)
                            end;
                OTBStatLine_RTT.Reset();
                OTBStatLine_RTT.SetRange(Level1, Filtertext_P[1]);
                OTBStatLine_RTT.SetRange(Level2, Filtertext_P[2]);
                OTBStatLine_RTT.SetRange(Level3, Filtertext_P[3]);
                OTBStatLine_RTT.SetRange(Level4, Filtertext_P[4]);

                if not OTBStatLine_RTT.FindFirst() then begin
                    OTBStatLine_RTT.Init();
                    OTBStatLine_RTT.Level1 := Filtertext_P[1];
                    OTBStatLine_RTT.Level2 := Filtertext_P[2];
                    OTBStatLine_RTT.Level3 := Filtertext_P[3];
                    OTBStatLine_RTT.Level4 := Filtertext_P[4];
                    OTBStatLine_RTT.Insert();
                end;

                OTBStatLine_RTT."This Order Quantity" := OTBStatLine_RTT."This Order Quantity" + PurchLine_LT."Outstanding Quantity";
                OTBStatLine_RTT."This Order Purchase" := OTBStatLine_RTT."This Order Purchase" + PurchLine_LT."BET FN Net Outstanding Amt LCY";

                //### VK-Wert:
                OTBStatLine_RTT."This Order Sale" := OTBStatLine_RTT."This Order Sale" + PurchLine_LT."BET FN Outstd Gs Sales Amt LCY";

                if OTBStatLine_RTT."This Order Purchase" <> 0 then
                    OTBStatLine_RTT."This Order Calc." := (OTBStatLine_RTT."This Order Sale" - OTBStatLine_RTT."This Order Purchase") /
                                                       OTBStatLine_RTT."This Order Purchase" * 100
                else
                    OTBStatLine_RTT."This Order Calc." := 0;
                OTBStatLine_RTT.Modify();
            until PurchLine_LT.Next() = 0;


        //### Berechnung der Zeilen:
        OTBStatLine_RTT.Reset();

        Window_L.Open(CalculateLimitTxt);
        total_L := OTBStatLine_RTT.Count();
        Counter_L := 0;

        /*
        //### zum Testen: Ausgabe der temp. Tabelle
        if not CONFIRM ('TempLine_GTT.count: %1', true, OTBStatLine_GTT.Count()) then begin
          msg := '';
          if OTBStatLine_GTT.Find('-') then repeat
            msg := msg + '\' + OTBStatLine_GTT.Level1 + ' ' + OTBStatLine_GTT.Level2 + ' ';
          until OTBStatLine_GTT.Next() = 0;
          Message(msg);
          exit;
        end;
        */

        PlanStat_LT.Reset();
        if not PlanStat_LT.FindFirst() then begin
            PlanStat_LT.Init();
            PlanStat_LT.Index := 1;
            PlanStat_LT.Insert();
        end;


        if OTBStatLine_RTT.Find('-') then
            repeat
                Counter_L := Counter_L + 1;
                Window_L.Update(1, Round(Counter_L / total_L * 10000, 1));
                PurchStatEntry_LT.Reset();

                for i_L := 1 to 6 do begin
                    //### Filter aus temp. Tabelle nehmen:
                    case i_L of
                        1:
                            Filtertext_P[i_L] := OTBStatLine_RTT.Level1;
                        2:
                            Filtertext_P[i_L] := OTBStatLine_RTT.Level2;
                        3:
                            Filtertext_P[i_L] := OTBStatLine_RTT.Level3;
                        4:
                            Filtertext_P[i_L] := OTBStatLine_RTT.Level4;
                    end;

                    if LevelCode_P[i_L] <> '' then
                        if not PlanLevel_LT.Get(LevelCode_P[i_L]) then
                            Error(LevelDoesNotExistErr)
                        else
                            case PlanLevel_LT."Index Table No." of
                                Database::Location:
                                    PlanStat_LT.SetRange(LocFilter, Filtertext_P[i_L]);       //### Filiale
                                Database::Vendor:
                                    PlanStat_LT.SetRange(VendorFilter, Filtertext_P[i_L]);    //### Lieferant
                                Database::"Item Category":
                                    PlanStat_LT.SetRange(ItemCatFilter, Filtertext_P[i_L]);   //### Warengruppe = Lager
                                Database::"BET FN Division":
                                    PlanStat_LT.SetRange(DivisFilter, Filtertext_P[i_L]);     //### Abteilung
                                Database::"BET FN Brand":
                                    PlanStat_LT.SetRange(BrandFilter, Filtertext_P[i_L]);     //### Marke
                                                                                              //### Saison wird IMMER gefiltert!
                                                                                              //5079230 : OTBBerechnung_LT.SetRange(Saisonfilter, Filtertext_G[i_L]);   //### Saison
                                Database::"BET FN Main Waregroup":
                                    PlanStat_LT.SetRange(MainWGFilter, Filtertext_P[i_L]);    //### Hauptwarengruppe
                                Database::"BET FN Planning Ent Info Temp":
                                    PlanStat_LT.SetRange(BrandFilter, Filtertext_P[i_L]);     //### Marke
                            end;
                end;


                //### 090713
                if UntilReceiptDate_P then
                    PlanStat_LT.SetFilter(DateFilter, '<=%1', PurchHeader_PT."Expected Receipt Date");
                //### ...090713


                //### 071221
                PlanStat_LT.SetRange(SeasonFilter, PurchHeader_PT."BET FN Order Season");
                PlanStat_LT.CalcFields("OTB Qty. Purchase"
                                      , "OTB Cost Am. Purchase"
                                      , "OTB Sales Am. Purchase"
                                      );
                OTBStatLine_RTT."Limit Plan Purchase" := PlanStat_LT."OTB Cost Am. Purchase";
                OTBStatLine_RTT."Limit Plan Quantity" := PlanStat_LT."OTB Qty. Purchase";
                OTBStatLine_RTT."Limit Plan Sale" := PlanStat_LT."OTB Sales Am. Purchase";
                if OTBStatLine_RTT."Limit Plan Purchase" <> 0 then
                    OTBStatLine_RTT."Limit Plan Calc." := (OTBStatLine_RTT."Limit Plan Sale" - OTBStatLine_RTT."Limit Plan Purchase") /
                                                              OTBStatLine_RTT."Limit Plan Purchase" * 100
                else
                    OTBStatLine_RTT."Limit Plan Calc." := 0;


                //### Standardmäßig die Einkaufszeilen verwenden:
                PlanStat_LT.CalcFields("FSE Purchase Quantity"
                                       , "FSE Purchase Value (Cost)"
                                       , "FSE Purchase Value"
                                       , "Outst. Qty. in Purch. Order"
                                       , "Outst. Amount Net Purch. Order"
                                       , "Outst. Gross Sales Amt. (LCY)"
                                       );

                OTBStatLine_RTT."Limit Act. Purchase" := PlanStat_LT."FSE Purchase Value (Cost)" + PlanStat_LT."Outst. Amount Net Purch. Order";
                OTBStatLine_RTT."Limit Act. Quantity" := PlanStat_LT."FSE Purchase Quantity" + PlanStat_LT."Outst. Qty. in Purch. Order";
                OTBStatLine_RTT."Limit Act. Sale" := PlanStat_LT."FSE Purchase Value" + PlanStat_LT."Outst. Gross Sales Amt. (LCY)";

                if OTBStatLine_RTT."Limit Act. Purchase" <> 0 then
                    OTBStatLine_RTT."Limit Act. Calc." := (OTBStatLine_RTT."Limit Act. Sale" - OTBStatLine_RTT."Limit Act. Purchase") /
                                                             OTBStatLine_RTT."Limit Act. Purchase" * 100
                else
                    OTBStatLine_RTT."Limit Act. Calc." := 0;

                OTBStatLine_RTT."Limit Rest Purchase" := OTBStatLine_RTT."Limit Plan Purchase" - OTBStatLine_RTT."Limit Act. Purchase";
                OTBStatLine_RTT."Limit Rest Quantity" := OTBStatLine_RTT."Limit Plan Quantity" - OTBStatLine_RTT."Limit Act. Quantity";
                OTBStatLine_RTT."Limit Rest Sale" := OTBStatLine_RTT."Limit Plan Sale" - OTBStatLine_RTT."Limit Act. Sale";


                if OTBStatLine_RTT."Limit Rest Purchase" <> 0 then
                    OTBStatLine_RTT."Limit Rest Calc." := (OTBStatLine_RTT."Limit Rest Sale" - OTBStatLine_RTT."Limit Rest Purchase") /
                                                      OTBStatLine_RTT."Limit Rest Purchase" * 100
                else
                    OTBStatLine_RTT."Limit Rest Calc." := 0;
                OTBStatLine_RTT.Modify();

            until OTBStatLine_RTT.Next() = 0;
        Window_L.Close();

    end;

    /// <summary>
    /// OpenSourceTableForm.
    /// </summary>
    /// <param name="TableNo_P">Integer.</param>
    /// <param name="Code_P">Code[10].</param>
    procedure OpenSourceTableForm(TableNo_P: Integer; Code_P: Code[10])
    var
        Brand_LT: Record "BET FN Brand";
        Division_LT: Record "BET FN Division";
        MainWG_LT: Record "BET FN Main Waregroup";
        ItemCat_LT: Record "Item Category";
        Location_LT: Record Location;
        Vendor_LT: Record Vendor;
    begin

        case TableNo_P of
            Database::Location:        //### Filiale
                if Location_LT.Get(Code_P) then
                    Page.RunModal(0, Location_LT);

            Database::Vendor:        //### Lieferant
                if Vendor_LT.Get(Code_P) then
                    Page.RunModal(0, Vendor_LT);

            Database::"Item Category":      //### WG
                if ItemCat_LT.Get(Code_P) then
                    Page.RunModal(0, ItemCat_LT);

            Database::"BET FN Division":   //### Abteilung
                if Division_LT.Get(Code_P) then
                    Page.RunModal(0, Division_LT);

            Database::"BET FN Brand":   //### Marke
                if Brand_LT.Get(Code_P) then
                    Page.RunModal(0, Brand_LT);

            Database::"BET FN Main Waregroup":   //### HWG
                if MainWG_LT.Get(Code_P) then
                    Page.RunModal(0, MainWG_LT);
        end;
    end;
}

