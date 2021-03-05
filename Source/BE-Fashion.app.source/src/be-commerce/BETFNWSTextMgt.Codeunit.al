/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407544 "BET FN WS Text Mgt"
{
    // [be-commerce]
    // BEDAV BC CW  11.05.15 WebshopChannel durchweg auf Code20
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell
    // beterna KWE 11.07.19 - .NET Codeunit entfernt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure EditText(Item_PT: Record Item; ColourCode_P: Code[35]; LanguageCode_P: Code[10]; Type_P: Integer; WebshopChannel_P: Code[20]): Boolean
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        TempTableTranslation_LTT: Record "BET FN Table Translation" temporary;
        WebshopChannel_LT: Record "BET FN WS Channel";
        BLOBTextEditMgt_LC: Codeunit "BET FN Blob Text Editor Mgt";
        RecRef_LRR: RecordRef;
        TextExists_L: Boolean;
        UseInternalEditor_L: Boolean;
        ConfirmExtTypeConversion_L: Boolean;
        Caption_L: Text;
        WebshopChannelMustBeEnteredErr: Label 'Webshop Channel must be filled.';
    begin
        // BEDAV USC 04.11.15 ColourCode_P Code10=>Code35
        if WebshopChannel_P = '' then
            Error(WebshopChannelMustBeEnteredErr);

        WebshopChannel_LT.Get(WebshopChannel_P);
        UseInternalEditor_L := WebshopChannel_LT."Use Internal Editor";
        ConfirmExtTypeConversion_L := WebshopChannel_LT."Confirm Ext.Type Conversion";

        // Text editieren
        TempTableTranslation_LTT.Reset();
        TempTableTranslation_LTT.DeleteAll();

        Clear(TempTableTranslation_LTT);
        if GetText(Item_PT, ColourCode_P, LanguageCode_P, Type_P, WebshopChannel_P, TableTranslation_LT) then begin
            TextExists_L := true;
            TableTranslation_LT.CalcFields("Formatted Text");
            TempTableTranslation_LTT := TableTranslation_LT;
            TempTableTranslation_LTT.Insert();
        end else begin
            TextExists_L := false;
            TempTableTranslation_LTT.Init();
            TempTableTranslation_LTT."Table ID" := Database::Item;
            TempTableTranslation_LTT.Code := WebshopChannel_P;
            TempTableTranslation_LTT."Code 2" := Item_PT."No.";
            TempTableTranslation_LTT."Code 3" := ColourCode_P;
            TempTableTranslation_LTT."Language Code" := LanguageCode_P;
            TempTableTranslation_LTT."Line Type" := Type_P;
            TempTableTranslation_LTT.Insert();
        end;

        RecRef_LRR.GetTable(TempTableTranslation_LTT);
        if (not BLOBTextEditMgt_LC.EditBLOB(RecRef_LRR, TempTableTranslation_LTT.FieldNo("Formatted Text"), false, false, UseInternalEditor_L, Caption_L, ConfirmExtTypeConversion_L))
        and not BLOBTextEditMgt_LC.IsEmptyBLOBText() then
            //IF (NOT BLOBTextEditMgt_LC.EditBLOB(RecRef_LRR,TempTableTranslation_LTT.FieldNo("Formatted Text"),false,false,UseInternalEditor_L,Caption_L)) AND NOT BLOBTextEditMgt_LC.IsEmptyBLOBText() then begin
            exit(false); // keine Änderung

        RecRef_LRR.SetTable(TempTableTranslation_LTT);
        if BLOBTextEditMgt_LC.IsEmptyBLOBText() then begin
            // bei leerem Text kann der Datensatz gelöscht werden
            if TextExists_L then begin
                TableTranslation_LT.Delete(true)
            end;
        end else begin
            if TextExists_L then begin
                TableTranslation_LT."Formatted Text" := TempTableTranslation_LTT."Formatted Text";
                TableTranslation_LT.Modify(true);
            end else begin
                FindOrCreateText(Item_PT, ColourCode_P, LanguageCode_P, Type_P, WebshopChannel_P, TableTranslation_LT);
                TableTranslation_LT."Formatted Text" := TempTableTranslation_LTT."Formatted Text";
                //Nicht Notwending, da in FindorCreate ExtendedTextLine_LT."Colour Code" := ExtendedTextLine_LTT."Colour Code";
                TableTranslation_LT.Modify(true);
            end;
        end;
        exit(true);

        /*
        IF UseInternalEditor_L then begin
          // nicht formatierter Langtext ...
          BLOBTextEditMgt_LC.BLOBtoText(BigText_L,RecRef_LRR,TempTableTranslation_LTT.FieldNo("Formatted Text"),FALSE);
          CurrentBigText_L := BigText_L;//Ursprungstextmerken!
          if not DotNetDialogFunctions_LC.BigTextDialog(false,80,BigText_L) then begin
            exit(false);
          end;
        
          BLOBTextEditMgt_LC.TextToBlob(RecRef_LRR,TempTableTranslation_LTT.FieldNo("Formatted Text"),BigText_L,false,FALSE);
          RecRef_LRR.SETTABLE(TempTableTranslation_LTT);
        
          // nun nur noch hier für intnernen Editor
          IF BigText_L.Length() = 0 then begin
            TableTranslation_LT.Delete(true);
            //Update auf Item auslösen, da Text geändert!
            //wird bereits in Tabletranslation ausgelöst!WebshopMgt_LC.SetUpdateItem(TableTranslation_LT."Code 2",WebshopChannel_P);
        
          end else begin
            if not BLOBTextEditMgt_LC.CompareBigText(BigText_L,CurrentBigText_L) then begin
              IF TextExists_L then begin
                TableTranslation_LT."Formatted Text" := TempTableTranslation_LTT."Formatted Text";
                TableTranslation_LT.Modify(true);
              end else begin
                FindOrCreateText(Item_PT,ColourCode_P,LanguageCode_P,Type_P,WebshopChannel_P,TableTranslation_LT);
                TableTranslation_LT."Formatted Text" := TempTableTranslation_LTT."Formatted Text";
                //Nicht Notwending, da in FindorCreate ExtendedTextLine_LT."Colour Code" := ExtendedTextLine_LTT."Colour Code";
                TableTranslation_LT.Modify(true);
              end;
              //Update auf Item auslösen, da Text geändert!
              //wird bereits in Tabletranslation ausgelöst!WebshopMgt_LC.SetUpdateItem(TableTranslation_LT."Code 2",WebshopChannel_P);
            end;
          end;
        
          // ... nicht formatierter Langtext
        end else begin
        
          // test HTML Editor
          IF (NOT BLOBTextEditMgt_LC.EditBLOB(RecRef_LRR,TempTableTranslation_LTT.FieldNo("Formatted Text"),false,false,FALSE)) AND
             (NOT BLOBTextEditMgt_LC.IsEmptyBLOBText) then begin
            exit(false); // keine Änderung
          end;
          RecRef_LRR.SETTABLE(TempTableTranslation_LTT);
          IF BLOBTextEditMgt_LC.IsEmptyBLOBText() then begin
        
            // bei leerem Text kann der Datensatz gelöscht werden
            IF TextExists_L then begin
              TableTranslation_LT.Delete(true);
            end;
          end else begin
            IF TextExists_L then begin
              TableTranslation_LT."Formatted Text" := TempTableTranslation_LTT."Formatted Text";
              TableTranslation_LT.Modify(true);
            end else begin
              FindOrCreateText(Item_PT,ColourCode_P,LanguageCode_P,Type_P,WebshopChannel_P,TableTranslation_LT);
              TableTranslation_LT."Formatted Text" := TempTableTranslation_LTT."Formatted Text";
              //Nicht Notwending, da in FindorCreate ExtendedTextLine_LT."Colour Code" := ExtendedTextLine_LTT."Colour Code";
              TableTranslation_LT.Modify(true);
            end;
          end;
          // ... test
        
        
          //TODO Error('Prüfen');
          {
          // formatierter RTF-Text - kann von Webshop jedoch wahrscheinlichen interpretiert werden ...
        
          //Rückgabewert in NAV ist dann nicht mehr interpretierbar!!!
          TempTableTranslation_LTT."Formatted Text".CREATEINSTREAM(InStream);
          Clear(TempBlob2_LTT);
          TempBlob2_LTT.Blob.CREATEOUTSTREAM(OutStream);
          Clear(TempBlob_LTT);
          TempBlob_LTT.Blob.CREATEOUTSTREAM(ImgOutStream);
        
          IF DotNetDialogFunctions_LC.RichTextDialogPage(false,InStream,OutStream,ImgOutStream) then begin
        
            TempBlob2_LTT.Blob.CREATEINSTREAM(InStream);
            if not InStream.EOS then begin
              // hier sind evtl. direkte Zuweisungen der Blobs möglich    ExtendedTextLine_LTT."Formatted Text" := TempBlob2_LTT.Blob
              TempTableTranslation_LTT."Formatted Text".CREATEOUTSTREAM(OutStream);
              COPYSTREAM(OutStream,InStream);
        
              BLOBTextEditMgt_LC.BLOBtoText(BigText_L,RecRef_LRR,TempTableTranslation_LTT.FieldNo("Formatted Text"),FALSE);
              //BLOBTextEditMgt_LC.TextToBlob(RecRef_LRR,TempTableTranslation_LTT.FieldNo("Formatted Text"),BigText_L,false,FALSE);
              //RecRef_LRR.SETTABLE(TempTableTranslation_LTT);
        
            end;
          end;
          // ... formatierter RTF-Text
          }
        end;
        exit(true);
        */

    end;

    [Scope('OnPrem')]
    procedure GetText(Item_PT: Record Item; ColourCode_P: Code[35]; LanguageCode_P: Code[10]; Type_P: Integer; WebshopChannel_P: Code[20]; var TableTranslation_PT: Record "BET FN Table Translation"): Boolean
    begin
        // BEDAV USC 04.11.15 ColourCode_P Code10=>Code35

        // Textzeile finden
        TableTranslation_PT.Reset();
        TableTranslation_PT.SetRange("Table ID", Database::Item);
        TableTranslation_PT.SetRange(Code, WebshopChannel_P);
        TableTranslation_PT.SetRange("Code 2", Item_PT."No.");
        TableTranslation_PT.SetRange("Code 3", ColourCode_P);
        TableTranslation_PT.SetRange("Language Code", LanguageCode_P);
        TableTranslation_PT.SetFilter("Line Type", '%1', Type_P);
        if TableTranslation_PT.FindSet() then
            exit(true);
    end;

    [Scope('OnPrem')]
    procedure GetTexts(Item_PT: Record Item; ColourCode_P: Code[35]; LanguageCode_P: Code[10]; WebshopChannel_P: Code[20]; var TableTranslation_PTT: Record "BET FN Table Translation" temporary): Boolean
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        Type_L: Integer;
    begin
        // BEDAV USC 04.11.15 ColourCode_P Code10=>Code35

        // Textzeile sammeln und zurückgeben
        for Type_L := 6 to 7 do   // Kurzbeschreibung, Langbeschreibung
            if GetText(Item_PT, ColourCode_P, LanguageCode_P, Type_L, WebshopChannel_P, TableTranslation_LT) then begin
                TableTranslation_LT.CalcFields("Formatted Text");
                TableTranslation_PTT.Init();
                TableTranslation_PTT.TransferFields(TableTranslation_LT);
                TableTranslation_PTT.Insert();
            end;
    end;

    [Scope('OnPrem')]
    procedure FindOrCreateText(Item_PT: Record Item; ColourCode_P: Code[35]; LanguageCode_P: Code[10]; Type_P: Integer; WebshopChannel_P: Code[20]; var TableTranslation_PT: Record "BET FN Table Translation")
    var
        WebshopChannelMustBeFilledErr: Label 'Webshop Channel must be filled.';
    begin
        // BEDAV USC 04.11.15 ColourCode_P Code10=>Code35

        if WebshopChannel_P = '' then
            Error(WebshopChannelMustBeFilledErr);

        if not GetText(Item_PT, ColourCode_P, LanguageCode_P, Type_P, WebshopChannel_P, TableTranslation_PT) then begin
            Clear(TableTranslation_PT);
            TableTranslation_PT.Init();
            TableTranslation_PT."Table ID" := Database::Item;
            TableTranslation_PT.Code := WebshopChannel_P;
            TableTranslation_PT."Code 2" := Item_PT."No.";
            TableTranslation_PT."Code 3" := ColourCode_P;
            TableTranslation_PT."Language Code" := LanguageCode_P;
            TableTranslation_PT."Line Type" := Type_P;
            TableTranslation_PT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure FillTextArrays(var TextArray_P: array[10] of Text[1024]; var ExistsArray_P: array[10] of Boolean; Item_PT: Record Item; ColourCode_P: Code[35]; LanguageCode_P: Code[10]; WebshopChannel_P: Code[20])
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        BLOBTextEditMgt_LC: Codeunit "BET FN Blob Text Editor Mgt";
        RecRef_LRR: RecordRef;
        BigText_L: BigText;
        Type_L: Integer;
    begin
        // BEDAV USC 04.11.15 ColourCode_P Code10=>Code35

        // Arrays mit Existenz- und Textdaten füllen
        for Type_L := 0 to TableTranslation_LT."Line Type"::"Long Description" do begin
            ExistsArray_P[Type_L + 1] := GetText(Item_PT, ColourCode_P, LanguageCode_P, Type_L, WebshopChannel_P, TableTranslation_LT);
            Clear(TextArray_P[Type_L + 1]);
            if ExistsArray_P[Type_L + 1] then begin
                RecRef_LRR.GetTable(TableTranslation_LT);
                BLOBTextEditMgt_LC.BLOBtoText(BigText_L, RecRef_LRR, TableTranslation_LT.FieldNo("Formatted Text"), false);
                BigText_L.GetSubText(TextArray_P[Type_L + 1], 1, MaxStrLen(TextArray_P[Type_L + 1]));
                TextArray_P[Type_L + 1] := BLOBTextEditMgt_LC.ReplaceNewLine(TextArray_P[Type_L + 1]);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetMetaTitle(Item_PT: Record Item; Language_P: Code[10]; WebshopChannel_P: Code[20]): Text[250]
    var
        TableTranslation_LT: Record "BET FN Table Translation";
    begin
        Clear(TableTranslation_LT);
        TableTranslation_LT.SetRange("Table ID", Database::Item);
        TableTranslation_LT.SetRange(Code, WebshopChannel_P);
        TableTranslation_LT.SetRange("Code 2", Item_PT."No.");
        TableTranslation_LT.SetRange("Language Code", Language_P);
        TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Meta Title");
        if TableTranslation_LT.FindLast() then
            exit(TableTranslation_LT.Text);
    end;

    [Scope('OnPrem')]
    procedure GetFirstLanguageChannelFromItem(Item_PT: Record Item; Language_PT: Code[10]; var WebshopChannel_P: Code[20]): Boolean
    var
        TableTranslation_LT: Record "BET FN Table Translation";
    begin
        Clear(WebshopChannel_P);
        TableTranslation_LT.Reset();
        TableTranslation_LT.SetRange("Table ID", Database::Item);
        TableTranslation_LT.SetRange("Code 2", Item_PT."No.");
        TableTranslation_LT.SetRange("Language Code", Language_PT);
        if TableTranslation_LT.FindSet() then
            repeat
                if TableTranslation_LT."Formatted Text".HasValue() then begin
                    WebshopChannel_P := TableTranslation_LT.Code;
                    exit(true);
                end;
            until TableTranslation_LT.Next() = 0;

        exit(false);
    end;

    [Scope('OnPrem')]
    procedure GetWebshopDescription(Database_P: Integer; Code1_P: Code[20]; Code2_P: Code[35]; Code3_P: Code[20]; Language_P: Code[10]; FieldNo_P: Integer): Text[250]
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        TableIDNotDefinedErr: Label 'Tabellen ID %1 nicht definierrt.', Comment = '%1';
    begin
        // beterna CLI 04.05.2020 #1393 Parameter Code2_P Länge geändert (Code20 => Code35)
        Clear(TableTranslation_LT);
        TableTranslation_LT.SetRange("Table ID", Database_P);
        TableTranslation_LT.SetRange("Field No.", FieldNo_P);

        case Database_P of
            Database::"BET FN Colours Assigned":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Artikel
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Vendor Colour":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Vendor
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Colour":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN WS Category":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Channel
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //WebshopKategorie
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN WS Category Assigned":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Channel
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //WebshopKategorie
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Dynamic Attribute":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Dynamic Attribute Code
                    TableTranslation_LT.SetRange("Code 2", '');  //''
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Dynamic Attribute Value":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Dynamic Attribute Code
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Value
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Free Text Attribute":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Free Text Code
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Free Text Attr Assgd":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Item
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Channel
                    TableTranslation_LT.SetRange("Code 3", Code3_P);  //Free Text Code
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            else
                Error(TableIDNotDefinedErr, Database_P);
        end;
        if TableTranslation_LT.FindFirst() then
            exit(TableTranslation_LT.Text);
    end;

    [Scope('OnPrem')]
    procedure LookUpWebshopDescription(Database_P: Integer; Code1_P: Code[20]; Code2_P: Code[35]; Code3_P: Code[20]; Language_P: Code[10]; LookUpdMode_P: Boolean; Editable_P: Boolean; FieldNo_P: Integer)
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        TableTranslations_LP: Page "BET FN Table Translations";
        TableIdNotDefinedErr: Label 'Table ID %1 not defined.', Comment = '%1';
    begin
        // beterna CLI 04.05.2020 #1393 Parameter Code2_P Länge geändert (Code20 => Code35)
        Clear(TableTranslation_LT);
        TableTranslation_LT.SetRange("Table ID", Database_P);
        TableTranslation_LT.SetRange("Field No.", FieldNo_P);

        case Database_P of
            Database::"BET FN Colours Assigned":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Artikel
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Vendor Colour":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Vendor
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Colour":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN WS Category":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Channel
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //WebshopKategorie
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN WS Category Assigned":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Channel
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //WebshopKategorie
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Dynamic Attribute":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Dynamic Attribute COde
                    TableTranslation_LT.SetRange("Code 2", '');  //''
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Dynamic Attribute Value":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Dynamic Attribute COde
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Value
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Free Text Attribute":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Free Text Code
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Free Text Attr Assgd":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Item
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Channel
                    TableTranslation_LT.SetRange("Code 3", Code3_P);  //Free Text Code
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;
            else
                Error(TableIdNotDefinedErr, Database_P);

        end;

        Clear(TableTranslations_LP);
        TableTranslations_LP.SetTableView(TableTranslation_LT);
        TableTranslations_LP.LookupMode(LookUpdMode_P);
        TableTranslations_LP.Editable(Editable_P);
        TableTranslations_LP.RunModal();
    end;

    [Scope('OnPrem')]
    procedure DeleteWebshopDescriptions(Database_P: Integer; Code1_P: Code[20]; Code2_P: Code[35]; Code3_P: Code[20]; Language_P: Code[10])
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        TableIdNotDefinedErr: Label 'Table ID %1 not defined.', Comment = '%1';
    begin
        // beterna CLI 04.05.2020 #1393 Parameter Code2_P Länge geändert (Code20 => Code35)
        Clear(TableTranslation_LT);
        TableTranslation_LT.SetRange("Table ID", Database_P);

        case Database_P of
            Database::"BET FN Colours Assigned":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Artikel
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Vendor Colour":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Vendor
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Colour":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN WS Category":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Channel
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //WebshopKategorie
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN WS Category Assigned":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Channel
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //WebshopKategorie
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Dynamic Attribute":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Dynamic Attribute COde
                    TableTranslation_LT.SetRange("Code 2", '');  //''
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Dynamic Attribute Value":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Dynamic Attribute COde
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Value
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Free Text Attribute":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Free Text Code
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Free Text Attr Assgd":
                begin
                    TableTranslation_LT.SetRange(Code, Code1_P);  //Item
                    TableTranslation_LT.SetRange("Code 2", Code2_P);  //Channel
                    TableTranslation_LT.SetRange("Code 3", Code3_P);  //Free Text Code
                    TableTranslation_LT.SetFilter("Language Code", Language_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            else
                Error(TableIdNotDefinedErr, Database_P);
        end;

        if (TableTranslation_LT.GetFilters() <> '') and (not TableTranslation_LT.IsEmpty()) then
            TableTranslation_LT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure CopyWebshopDescriptions(SourceType_P: Integer; SourceCode1_P: Code[20]; SourceCode2_P: Code[35]; SourceCode3_P: Code[20]; SourceLanguage_P: Code[10]; DestinationType_P: Integer; DestinationCode1_P: Code[20]; DestinationCode2_P: Code[35]; DestinationCode3_P: Code[20])
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        TableTranslation2_LT: Record "BET FN Table Translation";
        TableIdNotDefinedErr: Label 'Table ID %1 not defined.', Comment = '%1';
    begin
        // beterna CLI 04.05.2020 #1393 Parameter SourceCode2_P und DestinationCode2 Länge geändert (Code20 => Code35)
        Clear(TableTranslation_LT);
        TableTranslation_LT.SetRange("Table ID", SourceType_P);

        case SourceType_P of
            Database::"BET FN Colours Assigned":
                begin
                    TableTranslation_LT.SetRange(Code, SourceCode1_P);  //Artikel
                    TableTranslation_LT.SetRange("Code 2", SourceCode2_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", SourceLanguage_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Vendor Colour":
                begin
                    TableTranslation_LT.SetRange(Code, SourceCode1_P);  //Vendor
                    TableTranslation_LT.SetRange("Code 2", SourceCode2_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", SourceLanguage_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Colour":
                begin
                    TableTranslation_LT.SetRange(Code, SourceCode1_P);  //Farbe
                    TableTranslation_LT.SetFilter("Language Code", SourceLanguage_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN WS Category":
                begin
                    TableTranslation_LT.SetRange(Code, SourceCode1_P);  //Channel
                    TableTranslation_LT.SetRange("Code 2", SourceCode2_P);  //WebshopKategorie
                    TableTranslation_LT.SetFilter("Language Code", SourceLanguage_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN WS Category Assigned":
                begin
                    TableTranslation_LT.SetRange(Code, SourceCode1_P);  //Channel
                    TableTranslation_LT.SetRange("Code 2", SourceCode2_P);  //WebshopKategorie
                    TableTranslation_LT.SetFilter("Language Code", SourceLanguage_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Dynamic Attribute":
                begin
                    TableTranslation_LT.SetRange(Code, SourceCode1_P);  //Dynamic Attribute COde
                    TableTranslation_LT.SetRange("Code 2", '');  //''
                    TableTranslation_LT.SetFilter("Language Code", SourceLanguage_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Dynamic Attribute Value":
                begin
                    TableTranslation_LT.SetRange(Code, SourceCode1_P);  //Dynamic Attribute COde
                    TableTranslation_LT.SetRange("Code 2", SourceCode2_P);  //Value
                    TableTranslation_LT.SetFilter("Language Code", SourceLanguage_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Free Text Attribute":
                begin
                    TableTranslation_LT.SetRange(Code, SourceCode1_P);  //Free Text Code
                    TableTranslation_LT.SetFilter("Language Code", SourceLanguage_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            Database::"BET FN Free Text Attr Assgd":
                begin
                    TableTranslation_LT.SetRange(Code, SourceCode1_P);  //Item
                    TableTranslation_LT.SetRange("Code 2", SourceCode2_P);  //Channel
                    TableTranslation_LT.SetRange("Code 3", SourceCode3_P);  //Free Text Code
                    TableTranslation_LT.SetFilter("Language Code", SourceLanguage_P); //muss nicht gefüllt sein!
                    TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
                end;

            else
                Error(TableIdNotDefinedErr, SourceType_P);
        end;

        if not TableTranslation_LT.IsEmpty() then begin
            TableTranslation_LT.FindSet();
            repeat
                TableTranslation2_LT.Init();
                TableTranslation2_LT."Table ID" := DestinationType_P;
                TableTranslation2_LT.Code := DestinationCode1_P;
                TableTranslation2_LT."Code 2" := DestinationCode2_P;
                TableTranslation2_LT."Code 3" := DestinationCode3_P;
                TableTranslation2_LT."Language Code" := TableTranslation_LT."Language Code";
                TableTranslation2_LT."Line Type" := TableTranslation2_LT."Line Type"::"Table ID";
                TableTranslation2_LT.Text := TableTranslation_LT.Text;
                TableTranslation2_LT."Field No." := TableTranslation_LT."Field No.";
                TableTranslation2_LT.Insert();
            until TableTranslation_LT.Next() = 0;
        end;
    end;
}

