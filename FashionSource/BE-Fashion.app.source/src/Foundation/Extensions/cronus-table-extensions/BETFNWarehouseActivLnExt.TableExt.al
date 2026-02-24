/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232573 "BET FN Warehouse Activ Ln Ext" extends "Warehouse Activity Line"
{
    // Fashion WHS
    // 
    //                                               - VerifyFashionAttributes_FN
    //                                               - GetItemVariant_FN
    //                                               - GetSingleFashionAttributes_FN
    //                                               - LookUpModelCard_FN
    //                                               - GetEAN_FN
    //                          "OnValidateVariantCodeOnAfterGetItemVariant_FN" angelegt
    //                        - Bin Code - OnValidate(), Item No. - OnValidate(), Variant Code - OnValidate() in COD5232646 ausgelagert
    //                          "OnDeleteRelatedWhseActivLinesOnBeforeMessage_FN" angelegt
    //                        - "DeleteRelatedWhseActivLines" in COD5232646 ausgelagert

    fields
    {
        field(5232650; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
            begin
                // Fashion WHS...
                WhseActivLineFunctions_LC.LookUpModelCard_FN(Rec);
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // Fashion WHS...
                if "BET FN Item No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN Item No 2");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(5232651; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
            begin
                // Fashion WHS...
                WhseActivLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Colour"));
            end;
        }
        field(5232652; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
            begin
                // Fashion WHS...
                WhseActivLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size Run"));
            end;
        }
        field(5232653; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
            begin
                // Fashion WHS...
                WhseActivLineFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size"));
            end;
        }
        field(5232654; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5232655; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
                ItemVariant_LT: Record "Item Variant";
                WarehouseActivityLineBuffer_LT: Record "Warehouse Activity Line";
                FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension                
                // Fashion WHS...
                if ("BET FN EAN Code" <> '') and ("BET FN EAN Code" <> xRec."BET FN EAN Code") then begin
#pragma warning disable AL0432                    
                    FashionCheckMgt_LC.CheckEANCode("BET FN EAN Code", true);
#pragma warning restore AL0432
                    EAN_LT.Get("BET FN EAN Code");
                    case EAN_LT."EAN Type" of
                        EAN_LT."EAN Type"::"Item Variant":
                            begin
                                ItemVariant_LT.Get(EAN_LT."Item No.", EAN_LT."Variant Code");
                                WarehouseActivityLineBuffer_LT := Rec;
                                Validate("Item No.", EAN_LT."Item No.");
                                Validate("Variant Code", EAN_LT."Variant Code");
                                "BET FN EAN Code" := WarehouseActivityLineBuffer_LT."BET FN EAN Code";
                            end;
                    end;
                end;
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                
            end;
        }
        field(5232663; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = const("Item Reference Type"::"BET FN GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';
            trigger OnValidate()
            var
                ItemReference: Record "Item Reference";
                ItemVariant: Record "Item Variant";
                WarehouseActivityLineBuffer: Record "Warehouse Activity Line";
                BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension                
                if (Rec."BET FN GTIN Code" <> '') and (Rec."BET FN GTIN Code" <> xRec."BET FN GTIN Code") then begin
                    BETFNFashionCheckMgt.CheckGTINCode(Rec."BET FN GTIN Code", true);

                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", Rec."BET FN GTIN Code");
                    ItemReference.FindFirst();  // must exist

                    case ItemReference."Reference Type" of
                        "Item Reference Type"::"BET FN GTIN":
                            begin
                                ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code");
                                WarehouseActivityLineBuffer := Rec;
                                Rec.Validate("Item No.", ItemReference."Item No.");
                                Rec.Validate("Variant Code", ItemReference."Variant Code");
                                Rec."BET FN GTIN Code" := WarehouseActivityLineBuffer."BET FN GTIN Code";
                            end;
                    end;
                end;
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                
            end;
        }
        field(5232656; "BET FN Create From User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Create from user';
            ToolTip = 'Specifies the creating user.';
            ObsoleteState = Pending;
            ObsoleteReason = '#47981 Pending removal - use SystemCreatedBy (will be removed on version 30.4)';
            ObsoleteTag = '27.4';
        }
        field(5232657; "BET FN Create Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Date';
            ToolTip = 'Specifies the creation date.';
            ObsoleteState = Pending;
            ObsoleteReason = '#47981 Pending removal - use SystemCreatedAt (will be removed on version 30.4)';
            ObsoleteTag = '27.4';
        }
        field(5232658; "BET FN Create Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Time';
            ToolTip = 'Specifies the creation time.';
            ObsoleteState = Pending;
            ObsoleteReason = '#47981 Pending removal - use SystemCreatedAt (will be removed on version 30.4)';
            ObsoleteTag = '27.4';
        }
        field(5232659; "BET FN Process Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type';
            OptionCaption = ' ,Stacking,Whse. Replenishment,Transfer';
            OptionMembers = " ",Stacking,"Whse. Replenishment",Transfer;
        }
        field(5232660; "BET FN Container No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Container No.';
        }
        #region [pmde]
        field(5232661; "BET FN Picking Carriage No"; Code[20])
        {
            Caption = 'Picking Carriage Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Picking Carriage Header"."No.";
            ToolTip = 'Specifies the Picking Carriage No.';
        }
        field(5232662; "BET FN Picking Container No"; Code[20])
        {
            Caption = 'Picking Container No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Picking Carriage Line".Barcode where("Document No." = field("BET FN Picking Carriage No"),
                                                                   Barcode = field("BET FN Picking Container No"));
            ToolTip = 'Specifies the Picking Container No.';
        }
        #endregion [pmde]
    }
}
