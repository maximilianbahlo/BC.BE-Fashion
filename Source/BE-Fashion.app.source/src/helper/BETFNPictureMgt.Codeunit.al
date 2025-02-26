/// <summary>
/// [helper]
/// Modules: 
/// </summary>
codeunit 5079206 "BET FN Picture Mgt"
{
    Access = Public;

    procedure GetColourPicture(var RecordRef: RecordRef)
    var
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        TenantMedia: Record "Tenant Media";
        TempBlob: Codeunit "Temp Blob";
        FieldRefColourCode: FieldRef;
        FieldRefItemNo: FieldRef;
        FieldRefPicture: FieldRef;
        PictureInStream: InStream;
        PictureOutStream: OutStream;
    begin
        case RecordRef.Number() of
            Database::"BET FN Colour Entry Buffer":  // Colour Entry Buffer
                begin
                    FieldRefItemNo := RecordRef.Field(1);
                    FieldRefColourCode := RecordRef.Field(2);
                    FieldRefPicture := RecordRef.Field(50);

                    if BETFNColoursAssigned.Get(Format(FieldRefItemNo.Value()), Format(FieldRefColourCode.Value())) then
                        FieldRefPicture.Value(BETFNColoursAssigned.Picture)
                    else
                        if BETFNColour.Get(Format(FieldRefColourCode.Value())) then
                            FieldRefPicture.Value(BETFNColour.Picture);
                end;
            Database::"BET FN Matrix Buffer":  // Matrix Buffer
                begin
                    FieldRefItemNo := RecordRef.Field(2);
                    FieldRefColourCode := RecordRef.Field(3);
                    FieldRefPicture := RecordRef.Field(14);

                    if BETFNColoursAssigned.Get(Format(FieldRefItemNo.Value()), Format(FieldRefColourCode.Value())) and (BETFNColoursAssigned."Picture (Media)".Count > 0) then begin
                        TenantMedia.Get(BETFNColoursAssigned.Picture.MediaId);
                        TenantMedia.CalcFields(Content);
                        if TenantMedia.Content.HasValue then begin
                            TenantMedia.Content.CreateInStream(PictureInStream);
                            TempBlob.CreateOutStream(PictureOutStream);
                            CopyStream(PictureOutStream, PictureInStream);
                            TempBlob.ToFieldRef(FieldRefPicture);
                        end;
                    end else
                        if BETFNColour.Get(Format(FieldRefColourCode.Value())) then begin
                            TenantMedia.Get(BETFNColour.Picture.MediaId);
                            TenantMedia.CalcFields(Content);
                            if TenantMedia.Content.HasValue then begin
                                TenantMedia.Content.CreateInStream(PictureInStream);
                                TempBlob.CreateOutStream(PictureOutStream);
                                CopyStream(PictureOutStream, PictureInStream);
                                TempBlob.ToFieldRef(FieldRefPicture);
                            end;
                        end;
                end;
        end;
    end;

    procedure GetWashingLabelPicture(var RecRef_PRR: RecordRef)
    var
        BETFNWashingLabels: Record "BET FN Washing Labels";
        TenantMedia: Record "Tenant Media";
        FieldRefPicture: FieldRef;
        FieldRefWashingLabelCode: FieldRef;
        WashingLabelCode: Code[10];
    begin
        case RecRef_PRR.Number() of
            Database::"BET FN Washing Labels Assigned":
                begin
                    FieldRefWashingLabelCode := RecRef_PRR.Field(2);
                    FieldRefPicture := RecRef_PRR.Field(10);
                    WashingLabelCode := Format(FieldRefWashingLabelCode);
                    if BETFNWashingLabels.Get(WashingLabelCode) then;
                end;
            Database::"BET FN Washing Labels":
                begin
                    FieldRefWashingLabelCode := RecRef_PRR.Field(1);
                    FieldRefPicture := RecRef_PRR.Field(10);
                    WashingLabelCode := Format(FieldRefWashingLabelCode);
                    if BETFNWashingLabels.Get(WashingLabelCode) then;
                end;
        end;

        if TenantMedia.Get(BETFNWashingLabels."Picture Media".MediaId) then begin
            TenantMedia.CalcFields(Content);
            FieldRefPicture.Value(TenantMedia.Content);
        end;
    end;

    internal procedure InitializeWashingLabels()
    var
        BETFNWashingLabels: Record "BET FN Washing Labels";
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNWashingType: Enum "BET FN Washing Type";
        ConfirmQst: Label 'Do you want to initialize the washing labels? This will delete all existing washing labels.';
    begin
        if not ConfirmManagement.GetResponse(ConfirmQst) then
            exit;

        BETFNWashingLabels.Reset();
        BETFNWashingLabels.DeleteAll(true);

        InitializeWashingLabel('W01', BETFNWashingType::Washing, 'Max. Temp. 95°C', 'Maximale Waschtemperatur 95 °C normaler Prozess');
        InitializeWashingLabel('W02', BETFNWashingType::Washing, 'Max. Temp. 70°C', 'Maximale Waschtemperatur 70 °C normaler Prozess');
        InitializeWashingLabel('W03', BETFNWashingType::Washing, 'Max. Temp. 60°C', 'Maximale Waschtemperatur 60 °C normaler Prozess');
        InitializeWashingLabel('W04', BETFNWashingType::Washing, 'Max. Temp. 60°C schonend', 'Maximale Waschtemperatur 60 °C schonemder Prozess');
        InitializeWashingLabel('W05', BETFNWashingType::Washing, 'Max. Temp. 50°C', 'Maximale Waschtemperatur 50 °C normaler Prozess');
        InitializeWashingLabel('W06', BETFNWashingType::Washing, 'Max. Temp. 50°C schonend', 'Maximale Waschtemperatur 50 °C schonender Prozess');
        InitializeWashingLabel('W07', BETFNWashingType::Washing, 'Max. Temp. 40°C', 'Maximale Waschtemperatur 40 °C normaler Prozess');
        InitializeWashingLabel('W08', BETFNWashingType::Washing, 'Max. Temp. 40°C schonend', 'Maximale Waschtemperatur 40 °C schonender Prozess');
        InitializeWashingLabel('W09', BETFNWashingType::Washing, 'Max. Temp. 40°C sehr schonend', 'Maximale Waschtemperatur 40 °C sehr schonender Prozess');
        InitializeWashingLabel('W10', BETFNWashingType::Washing, 'Max. Temp. 30°C', 'Maximale Waschtemperatur 30 °C normaler Prozess');
        InitializeWashingLabel('W11', BETFNWashingType::Washing, 'Max. Temp. 30°C schonend', 'Maximale Waschtemperatur 30 °C schonender Prozess');
        InitializeWashingLabel('W12', BETFNWashingType::Washing, 'Max. Temp. 30°C sehr schonend', 'Maximale Waschtemperatur 30 °C sehr schonender Prozess');
        InitializeWashingLabel('W13', BETFNWashingType::Washing, 'Handwäsche Temp. 40°C ', 'Handwäsche Höchstemperatur 40 °C');
        InitializeWashingLabel('W14', BETFNWashingType::Washing, 'Handwäsche schonend', 'Schonende Handwäsche Wassertemperatur entspricht Umgebungstemperatur');
        InitializeWashingLabel('W15', BETFNWashingType::Washing, 'Nicht waschen', 'Nicht waschen');

        InitializeWashingLabel('B01', BETFNWashingType::Bleaching, 'Bleichen erlaubt', 'Chlor- oder Sauerstoffbleiche erlaubt');
        InitializeWashingLabel('B02', BETFNWashingType::Bleaching, 'Sauerstoffbleichen erlaubt', 'Nur Sauerstoffbleiche (keine Chlorbleiche) erlaubt');
        InitializeWashingLabel('B03', BETFNWashingType::Bleaching, 'Nicht bleichen', 'Nicht bleichen');

        InitializeWashingLabel('D01', BETFNWashingType::Drying, 'Trocknen erlaubt Temp. 80°C', 'Trocknen im Wäschetrockner/Tumbler möglich, normale Temperatur 80 °C normaler Prozess');
        InitializeWashingLabel('D02', BETFNWashingType::Drying, 'Trocknen erlaubt Temp. 60°C', 'Trocknen im Wäschetrockner/Tumbler möglich, niedrige Temperatur 60 °C schonender Prozess');
        InitializeWashingLabel('D03', BETFNWashingType::Drying, 'Wäschetrockner nicht erlaubt', 'Nicht im Wäschetrockner/Tumbler trocknen');
        InitializeWashingLabel('D04', BETFNWashingType::Drying, 'Trocknen auf der Wäscheleine', 'Trocknen auf der Wäscheleine');
        InitializeWashingLabel('D05', BETFNWashingType::Drying, 'Tropfnass Trocknen', 'Trocknen aus dem tropfnassen Zustand');
        InitializeWashingLabel('D06', BETFNWashingType::Drying, 'Liegend trocknen', 'Liegend trocknen');
        InitializeWashingLabel('D07', BETFNWashingType::Drying, 'Tropfnass liegend trocknen', 'Liegend trocknen aus dem tropfnassen Zustand');
        InitializeWashingLabel('D08', BETFNWashingType::Drying, 'Trocknen Wäscheleine Schatten', 'Trocknen auf der Wäscheleine im Schatten');
        InitializeWashingLabel('D09', BETFNWashingType::Drying, 'Tropfnass trocknen Schatten', 'Trocknen aus dem tropfnassen Zustand im Schatten');
        InitializeWashingLabel('D10', BETFNWashingType::Drying, 'Liegend trocknen Schatten', 'Liegend trocknen im Schatten');
        InitializeWashingLabel('D11', BETFNWashingType::Drying, 'Tropfnass liegend Schatten', 'Liegend trocknen aus dem tropfnassen Zustand im Schatten');

        InitializeWashingLabel('I01', BETFNWashingType::Ironing, 'Bügeln erlaubt Temp. 210°C', 'Bügeln mit einer Höchsttemperatur der Bügeleisensohle von 210 °C');
        InitializeWashingLabel('I02', BETFNWashingType::Ironing, 'Bügeln erlaubt Temp. 160°C', 'Bügeln mit einer Höchsttemperatur der Bügeleisensohle von 160 °C');
        InitializeWashingLabel('I03', BETFNWashingType::Ironing, 'Bügeln erlaubt Temp. 120°C', 'Bügeln mit einer Höchsttemperatur der Bügeleisensohle von 120 °C, bügeln mit Dampf kann zu irreparablen Schäden führen');
        InitializeWashingLabel('I04', BETFNWashingType::Ironing, 'Bügeln Temp. 120°C ohne Dampf', 'Bügeln mit einer Höchsttemperatur der Bügeleisensohle von 120 °C ohne Dampf');
        InitializeWashingLabel('I05', BETFNWashingType::Ironing, 'Nicht bügeln', 'Nicht bügeln');

        InitializeWashingLabel('P01', BETFNWashingType::"Dry Cleaning", 'Prof. Nassrein. normal', 'Professionelle Nassreinigung, normaler Prozess');
        InitializeWashingLabel('P02', BETFNWashingType::"Dry Cleaning", 'Prof. Nassrein. schonend', 'Professionelle Nassreinigung, schonender Prozess');
        InitializeWashingLabel('P03', BETFNWashingType::"Dry Cleaning", 'Prof. Nassrein. sehr schonend', 'Professionelle Nassreinigung, sehr schonender Prozess');
        InitializeWashingLabel('P04', BETFNWashingType::"Dry Cleaning", 'Nicht nassreinigen', 'Nicht nassreinigen');
        InitializeWashingLabel('P05', BETFNWashingType::"Dry Cleaning", 'Prof. Trockenrein.', 'Professionelle Trockenreinigung mit Perchlorethylen, Dibutoxy- methan und allen unter Symbol F aufgelisteten Lösemitteln, normaler Prozess');
        InitializeWashingLabel('P06', BETFNWashingType::"Dry Cleaning", 'Prof. Trockenrein. schonend', 'Professionelle Trockenreinigung mit Perchlorethylen, Dibutoxymethan und allen unter Symbol F aufgelisteten Lösemitteln, schonender Prozess');
        InitializeWashingLabel('P07', BETFNWashingType::"Dry Cleaning", 'Prof. Trockenrein. sehr schon.', 'Professionelle Trockenreinigung mit Perchlorethylen, Dibutoxymethan und allen unter Symbol F aufgelisteten Lösemitteln, sehr schonender Prozess');
        InitializeWashingLabel('P08', BETFNWashingType::"Dry Cleaning", 'Nicht trockenreinigen', 'Nicht trockenreinigen');
        InitializeWashingLabel('P09', BETFNWashingType::"Dry Cleaning", 'Trockenrein. Kohlenwass. norma', 'Professionelle Trockenreinigung mit Kohlenwasserstoffen (Destillationstemperatur zwischen 150 °C und 210 °C, Flammpunkt zwischen 38 °C and 70 °C) und Decamethylpentacyclosiloxan, normaler Prozess');
        InitializeWashingLabel('P10', BETFNWashingType::"Dry Cleaning", 'Trockenrein. Kohlenwass. schon', 'Professionelle Trockenreinigung mit Kohlenwasserstoffen (Destillationstemperatur zwischen 150 °C und 210 °C Flammpunkt zwischen 38 °C and 70 °C) und Decamethylpentacyclosiloxan, schonender Prozess');
    end;

    internal procedure InitializeWashingLabel(WashingLabelCode: Code[10]; BETFNWashingType: Enum "BET FN Washing Type"; Description_P: Text[30]; LongText_P: Text[250])
    var
        BETFNWashingLabels: Record "BET FN Washing Labels";
    begin
        BETFNWashingLabels.Init();
        BETFNWashingLabels.Validate(Code, WashingLabelCode);
        BETFNWashingLabels.Insert(true);
        BETFNWashingLabels.Validate("Washing Type", BETFNWashingType);
        BETFNWashingLabels.Validate(Description, Description_P);
        BETFNWashingLabels.Validate("Long Text", LongText_P);
        BETFNWashingLabels.Modify(true);
    end;

    internal procedure ImportWashingLabelPictures()
    var
        BETFNWashingLabels: Record "BET FN Washing Labels";
        FileManagement: Codeunit "File Management";
        DataCompression: Codeunit "Data Compression";
        TempBlob: Codeunit "Temp Blob";
        BETFNWashingLabelCode: Code[10];
        EntryList: List of [Text];
        EntryListKey: Text;
        ZipFileName: Text;
        FileName: Text;
        FileExtension: Text;
        InStream: InStream;
        OutStream: OutStream;
        EntryInStream: InStream;
        SelectZIPFileMsg: Label 'Select ZIP File';
        FileCount: Integer;
        ImportedMsg: Label 'Washing Label Pictures imported successfully.';
    begin
        if not UploadIntoStream(SelectZIPFileMsg, '', 'Zip Files|*.zip', ZipFileName, InStream) then
            Error('');

        DataCompression.OpenZipArchive(InStream, false);
        DataCompression.GetEntryList(EntryList);

        FileCount := 0;
        foreach EntryListKey in EntryList do begin
            FileName := CopyStr(FileManagement.GetFileNameWithoutExtension(EntryListKey), 1, MaxStrLen(FileName));
            FileExtension := CopyStr(FileManagement.GetExtension(EntryListKey), 1, MaxStrLen(FileExtension));
            if FileExtension = 'png' then begin
                Clear(BETFNWashingLabelCode);
                GetCorrespondingWashingLabelForFilename(EntryListKey, BETFNWashingLabelCode);
                if BETFNWashingLabelCode <> '' then begin
                    TempBlob.CreateOutStream(OutStream);
                    DataCompression.ExtractEntry(EntryListKey, OutStream);
                    TempBlob.CreateInStream(EntryInStream);
                    BETFNWashingLabels.Get(BETFNWashingLabelCode);
                    BETFNWashingLabels."Picture Media".ImportStream(EntryInStream, FileName);
                    BETFNWashingLabels.Modify(true);
                    FileCount += 1;
                end;
            end;
        end;

        DataCompression.CloseZipArchive();

        if FileCount > 0 then
            Message(ImportedMsg);
    end;

    local procedure GetCorrespondingWashingLabelForFilename(EntryListKey_P: Text; var WashingLabelCode: Code[10])
    begin
        case EntryListKey_P of
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_95_BK.png':
                WashingLabelCode := 'W01';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_70_BK.png':
                WashingLabelCode := 'W02';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_60_BK.png':
                WashingLabelCode := 'W03';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_60_mild_BK.png':
                WashingLabelCode := 'W04';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_50_BK.png':
                WashingLabelCode := 'W05';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_50_mild_BK.png':
                WashingLabelCode := 'W06';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_40_BK.png':
                WashingLabelCode := 'W07';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_40_mild_BK.png':
                WashingLabelCode := 'W08';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_40_gentle_BK.png':
                WashingLabelCode := 'W09';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_30_BK.png':
                WashingLabelCode := 'W10';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_30_mild_BK.png':
                WashingLabelCode := 'W11';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_30_gentle_BK.png':
                WashingLabelCode := 'W12';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_hand_BK.png':
                WashingLabelCode := 'W13';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_hand_30_gentle_BK.png':
                WashingLabelCode := 'W14';
            'GINETEX_symbols_png_black/GIN_symbols_washing_BK/gin_sym_was_not_BK.png':
                WashingLabelCode := 'W15';
            'GINETEX_symbols_png_black/GIN_symbols_bleaching_BK/gin_sym_ble_BK.png':
                WashingLabelCode := 'B01';
            'GINETEX_symbols_png_black/GIN_symbols_bleaching_BK/gin_sym_ble_limited_BK.png':
                WashingLabelCode := 'B02';
            'GINETEX_symbols_png_black/GIN_symbols_bleaching_BK/gin_sym_ble_not_BK.png':
                WashingLabelCode := 'B03';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_normal_BK.png':
                WashingLabelCode := 'D01';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_low_BK.png':
                WashingLabelCode := 'D02';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_not_BK.png':
                WashingLabelCode := 'D03';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_line_BK.png':
                WashingLabelCode := 'D04';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_drip_line_BK.png':
                WashingLabelCode := 'D05';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_flat_BK.png':
                WashingLabelCode := 'D06';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_drip_flat_BK.png':
                WashingLabelCode := 'D07';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_line_shade_BK.png':
                WashingLabelCode := 'D08';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_drip_line_shade_BK.png':
                WashingLabelCode := 'D09';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_flat_shade_BK.png':
                WashingLabelCode := 'D10';
            'GINETEX_symbols_png_black/GIN_symbols_drying_BK/gin_sym_dry_drip_flat_shade_BK.png':
                WashingLabelCode := 'D11';
            'GINETEX_symbols_png_black/GIN_symbols_ironing_BK/gin_sym_iro_max_200_BK.png':
                WashingLabelCode := 'I01';
            'GINETEX_symbols_png_black/GIN_symbols_ironing_BK/gin_sym_iro_max_150_BK.png':
                WashingLabelCode := 'I02';
            'GINETEX_symbols_png_black/GIN_symbols_ironing_BK/gin_sym_iro_max_110_BK.png':
                WashingLabelCode := 'I03';
            'GINETEX_symbols_png_black/GIN_symbols_ironing_BK/gin_sym_iro_max_110_no_steam_BK.png':
                WashingLabelCode := 'I04';
            'GINETEX_symbols_png_black/GIN_symbols_ironing_BK/gin_sym_iro_not_BK.png':
                WashingLabelCode := 'I05';
            'GINETEX_symbols_png_black/GIN_symbols_prof_textile_care_BK/gin_sym_pro_wet_w_normal_BK.png':
                WashingLabelCode := 'P01';
            'GINETEX_symbols_png_black/GIN_symbols_prof_textile_care_BK/gin_sym_pro_wet_w_mild_BK.png':
                WashingLabelCode := 'P02';
            'GINETEX_symbols_png_black/GIN_symbols_prof_textile_care_BK/gin_sym_pro_wet_w_gentle_BK.png':
                WashingLabelCode := 'P03';
            'GINETEX_symbols_png_black/GIN_symbols_prof_textile_care_BK/gin_sym_pro_wet_not_BK.png':
                WashingLabelCode := 'P04';
            'GINETEX_symbols_png_black/GIN_symbols_prof_textile_care_BK/gin_sym_pro_dry_p_normal_BK.png':
                WashingLabelCode := 'P05';
            'GINETEX_symbols_png_black/GIN_symbols_prof_textile_care_BK/gin_sym_pro_dry_p_mild_BK.png':
                WashingLabelCode := 'P06';
            'GINETEX_symbols_png_black/GIN_symbols_prof_textile_care_BK/gin_sym_pro_dry_p_gentle_BK.png':
                WashingLabelCode := 'P07';
            'GINETEX_symbols_png_black/GIN_symbols_prof_textile_care_BK/gin_sym_pro_dry_not_BK.png':
                WashingLabelCode := 'P08';
            'GINETEX_symbols_png_black/GIN_symbols_prof_textile_care_BK/gin_sym_pro_dry_f_normal_BK.png':
                WashingLabelCode := 'P09';
            'GINETEX_symbols_png_black/GIN_symbols_prof_textile_care_BK/gin_sym_pro_dry_f_mild_BK.png':
                WashingLabelCode := 'P10';
        end;
    end;
}

