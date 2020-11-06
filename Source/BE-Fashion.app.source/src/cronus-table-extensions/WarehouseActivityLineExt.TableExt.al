/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232573 "Warehouse Activity Line Ext" extends "Warehouse Activity Line"
{
    // Fashion WHS
    // 
    // BEDAV USC 15.10.15+27.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 22.02.16 Zentrale EAN FKT.
    // beterna CLI 01.08.19 Code-Isolierung: - FN-Funktionen in CO5079413 "Whse.Activ.-Line Functions" ausgelagert, Funtionsaufrufe angepasst:
    //                                               - VerifyFashionAttributes_FN
    //                                               - GetItemVariant_FN
    //                                               - GetSingleFashionAttributes_FN
    //                                               - LookUpModelCard_FN
    //                                               - GetEAN_FN
    // beterna CLI 09.08.19 Code-Isolierung: - FN-Funktion SetDontShowMessage_FN gelöscht
    // beterna KWE 22.08.2019 - OnInsert(), OnDelete() in COD5232646 ausgelagert
    // beterna KWE 27.08.2019 - "OnValidateItemNoOnAfterValidateUoMCode_FN", "OnValidateBinCodeOnAfterGetBin_FN",
    //                          "OnValidateVariantCodeOnAfterGetItemVariant_FN" angelegt
    //                        - Bin Code - OnValidate(), Item No. - OnValidate(), Variant Code - OnValidate() in COD5232646 ausgelagert
    // beterna KWE 28.08.2019 - "OnDeleteRelatedWhseActivLinesOnBeforeConfirm_FN", "OnDeleteRelatedWhseActivLinesOnBeforeConfirmDeleteLine_FN",
    //                          "OnDeleteRelatedWhseActivLinesOnBeforeMessage_FN" angelegt
    //                        - "DeleteRelatedWhseActivLines" in COD5232646 ausgelagert
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen

    fields
    {
        field(5232650; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN WHS';

            trigger OnLookup()
            var
                WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
            begin
                // Fashion WHS...
                WhseActivLineFunctions_LC.LookUpModelCard_FN(Rec);
                // ...Fashion WHS
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // Fashion WHS...
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
                // ...Fashion WHS
            end;
        }
        field(5232651; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'colore';
            Description = 'FN WHS BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
            begin
                // Fashion WHS...
                WhseActivLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo(Colour));
                // ...Fashion WHS
            end;
        }
        field(5232652; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'unità di misura';
            Description = 'FN WHS';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
            begin
                // Fashion WHS...
                WhseActivLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Size Run"));
                // ...Fashion WHS
            end;
        }
        field(5232653; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN WHS';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
            begin
                // Fashion WHS...
                WhseActivLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo(Size));
                // ...Fashion WHS
            end;
        }
        field(5232654; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'FN WHS BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232655; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN WHS';
            TableRelation = EAN;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                EAN_LT: Record EAN;
                ItemVariant_LT: Record "Item Variant";
                WarehouseActivityLineBuffer_LT: Record "Warehouse Activity Line";
                FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
            begin
                // Fashion WHS...
                if ("EAN-Code" <> '') and ("EAN-Code" <> xRec."EAN-Code") then begin
                    FashionCheckMgt_LC.CheckEANCode("EAN-Code", true);
                    EAN_LT.Get("EAN-Code");
                    case EAN_LT."EAN Type" of
                        EAN_LT."EAN Type"::"Item Variant":
                            begin
                                ItemVariant_LT.Get(EAN_LT."Item No.", EAN_LT."Variant Code");
                                WarehouseActivityLineBuffer_LT := Rec;
                                Validate("Item No.", EAN_LT."Item No.");
                                Validate("Variant Code", EAN_LT."Variant Code");
                                "EAN-Code" := WarehouseActivityLineBuffer_LT."EAN-Code";
                            end;
                    end;
                end;
                // ...Fashion WHS
            end;
        }
        field(5232656; "Create from user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Create from user';
            Description = 'FN WHS';
        }
        field(5232657; "Create Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Date';
            Description = 'FN WHS';
        }
        field(5232658; "Create Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Time';
            Description = 'FN WHS';
        }
        field(5232659; "Process Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type';
            Description = 'FN WHS,Pflege NUR über Kopf, keine Abweichung zum Kopf, für C68007';
            OptionCaption = ' ,Stacking,Whse. Replenishment,Transfer';
            OptionMembers = " ",Stacking,"Whse. Replenishment",Transfer;
        }
        field(5232660; "Container No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Container No.';
            Description = 'FN WHS FL 19.02.16';
        }
        #region [pmde]
        field(5232661; "Picking Carriage No."; Code[10])
        {
            Caption = 'Picking Carriage Code';
            DataClassification = ToBeClassified;
            Description = 'beterna SFI 21.04.20 PMDE';
            TableRelation = "Picking Carriage Header"."No.";
        }
        field(5232662; "Picking Container No."; Code[10])
        {
            Caption = 'Picking Container No.';
            DataClassification = ToBeClassified;
            Description = 'beterna SFI 21.04.20 PMDE';
            TableRelation = "Picking Carriage Line".Barcode WHERE("Document No." = FIELD("Picking Carriage No."),
                                                                   Barcode = FIELD("Picking Container No."));
        }
        #endregion [pmde]
    }
}
