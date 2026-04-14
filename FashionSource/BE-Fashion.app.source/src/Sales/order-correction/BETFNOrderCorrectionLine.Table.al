/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
table 5079262 "BET FN Order Correction Line"
{
    Caption = 'Order Correction Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Order Correction Header" = r,
                      tabledata "BET FN Order Correction Line" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Order Correction Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(10; Type; Enum "BET FN Order Correction Type")
        {
            Caption = 'Type';

            trigger OnValidate()
            var
                TypeChangeNotPossibleErr: Label 'To change type is not possible,because exists lines with type "%1".', Comment = '%1';
            begin
                if Type <> xRec.Type then begin
                    CorrectionDocLine_GT.SetRange("Document No.", "Document No.");
                    CorrectionDocLine_GT.SetRange(Type, xRec.Type);
                    if CorrectionDocLine_GT.Find('-') then
                        Error(TypeChangeNotPossibleErr, xRec.Type);
                end;
            end;
        }
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> xRec."Item No." then begin
                    Colour := '';
                    "Size Run" := '';
                    Size := '';
                    "Variant Code" := '';
                end;

                if "Item No." = '' then
                    Validate("Substitute Item No.", '');

                if CurrFieldNo = FieldNo("Item No.") then
                    GetSingleFashionAttributes(Rec);

                if Item_LT.Get("Item No.") then begin
                    Description := Item_LT.Description;
                    "Description 2" := Item_LT."Description 2";
                    "Item No. 2" := Item_LT."No. 2";
                end else begin
                    Description := '';
                    "Description 2" := '';
                    "Item No. 2" := '';
                end;
            end;
        }
        field(12; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo(Colour));
                Validate("Substitute Colour", '');
            end;
        }
        field(13; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Size Run"));
                Validate("Substitute Size Run", '');
            end;
        }
        field(14; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo(Size));
                Validate("Substitute Size", '');
            end;
        }
        field(15; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
            trigger OnValidate()
            begin
                if ItemVariant_GT.Get("Item No.", "Variant Code") then begin
                    Colour := ItemVariant_GT."BET FN Colour";
                    "Size Run" := ItemVariant_GT."BET FN Size Run";
                    Size := ItemVariant_GT."BET FN Size";
                    VerifyFashionAttributes(FieldNo("Variant Code"));
                end else begin
                    "Variant Code" := '';
                    Colour := '';
                    "Size Run" := '';
                    Size := '';
                end;
            end;
        }
        field(16; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(20; "Substitute Item No."; Code[20])
        {
            Caption = 'Substitute Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Substitute Item No.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                GetSubSingleFashionAttributes(Rec);

                if "Substitute Item No." = '' then begin
                    "Substitute Colour" := '';
                    "Substitute Size Run" := '';
                    "Substitute Size" := '';
                    "Substitute Variant Code" := '';
                end;


                if Item_LT.Get("Substitute Item No.") then begin
                    "Substitute Item Descr." := Item_LT.Description;
                    "Substitute Item No. 2" := Item_LT."No. 2";
                end else begin
                    "Substitute Item Descr." := '';
                    "Substitute Item No. 2" := '';
                end;
            end;
        }
        field(21; "Substitute Colour"; Code[35])
        {
            Caption = 'Substitute Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Substitute Item No."));
            ToolTip = 'Specifies the Substitute Colour.';
            trigger OnValidate()
            begin
                GetAlternativeVariant(FieldNo("Substitute Colour"));
            end;
        }
        field(22; "Substitute Size Run"; Code[10])
        {
            Caption = 'Substitute Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Substitute Item No."));
            ToolTip = 'Specifies the Substitute Size Run.';
            trigger OnValidate()
            begin
                GetAlternativeVariant(FieldNo("Substitute Size Run"));
            end;
        }
        field(23; "Substitute Size"; Code[10])
        {
            Caption = 'Substitute Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Substitute Size Run"));
            ToolTip = 'Specifies the Substitute Size.';
            trigger OnValidate()
            begin
                GetAlternativeVariant(FieldNo("Substitute Size"));
            end;
        }
        field(25; "Substitute Variant Code"; Code[10])
        {
            Caption = 'Substitute Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Substitute Item No."));
            ToolTip = 'Specifies the Substitute Variant Code.';
            trigger OnValidate()
            begin
                if ItemVariant_GT.Get("Substitute Item No.", "Substitute Variant Code") then begin
                    "Substitute Colour" := ItemVariant_GT."BET FN Colour";
                    "Substitute Size Run" := ItemVariant_GT."BET FN Size Run";
                    "Substitute Size" := ItemVariant_GT."BET FN Size";
                    GetAlternativeVariant(FieldNo("Substitute Variant Code"));
                end else begin
                    "Variant Code" := '';
                    "Substitute Colour" := '';
                    "Substitute Size Run" := '';
                    "Substitute Size" := '';
                end;
            end;
        }
        field(26; "Substitute Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Substitute Item No."),
                                                                                "Colour Code" = field("Substitute Colour")));
            Caption = 'Substitute Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Substitute Colour Description.';
        }
        field(27; "New Shipment Date"; Date)
        {
            Caption = 'New Shipment Date';
            ToolTip = 'Specifies the New Shipment Date.';
            trigger OnValidate()
            var
                CorrectionDocument_LT: Record "BET FN Order Correction Header";
            begin
                CorrectionDocument_LT.Get("Document No.");
                CorrectionDocument_LT.TestField(Type, CorrectionDocument_LT.Type::"New Shipment Date");
            end;
        }
        field(30; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(31; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
        }
        field(40; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
                IsHandled: Boolean;
            begin

                BETFNOnBeforeLookUpNo2(Rec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                Item_LT.Reset();
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
                IsHandled: Boolean;
            begin
                BETFNOnBeforeValidateNo2(Rec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("Item No.", Item_LT."No.");
                        if CurrFieldNo = FieldNo("Item No. 2") then
                            GetSingleFashionAttributes(Rec);
                    end else
                        Error(NoIsNotUniqueErr);
                end else
                    Validate("Item No.", '');
            end;
        }
        field(41; "Substitute Item No. 2"; Code[20])
        {
            Caption = 'Substitute Item No. 2';
            ToolTip = 'Specifies the Substitute Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
                IsHandled: Boolean;
            begin

                BETFNOnBeforeLookUpSubstituteNo2(Rec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                Item_LT.Reset();
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Substitute Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                IsHandled: Boolean;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                BETFNOnBeforeValidateSubstituteNo2(Rec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;
                if "Substitute Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Substitute Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("Substitute Item No.", Item_LT."No.");
                        if CurrFieldNo = FieldNo("Substitute Item No. 2") then
                            GetSingleFashionAttributes(Rec);
                    end else
                        Error(NoIsNotUniqueErr);
                end else
                    Validate("Substitute Item No.", '');
            end;
        }
#pragma warning disable PC0020
        field(42; "Substitute Item Description"; Text[100])
        {
            Caption = 'Substitute Item Description';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by field "Substitute Item Descr."';
            ObsoleteTag = '26.5';
        }
#pragma warning restore PC0020
        field(43; "Substitute Item Descr."; Text[100])
        {
            Caption = 'Substitute Item Description';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Item No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        CorrectionDoc_GT.Get("Document No.");
        CorrectionDoc_GT.TestField(Status, CorrectionDoc_GT.Status::Open);
        CorrectionDoc_GT.TestField("Posting Date", 0D);
    end;

    trigger OnInsert()
    begin
        CorrectionDoc_GT.Get("Document No.");
        CorrectionDoc_GT.TestField(Status, CorrectionDoc_GT.Status::Open);
        Type := CorrectionDoc_GT.Type;
        "New Shipment Date" := CorrectionDoc_GT."New Shipment Date";
    end;

    trigger OnModify()
    var
        OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
    begin
        CorrectionDoc_GT.Get("Document No.");
        CorrectionDoc_GT.TestField(Status, CorrectionDoc_GT.Status::Open);
        CorrectionDoc_GT.TestField("Posting Date", 0D);

        OrderCorrectionMgt_LC.CorrLineTextDelete(Rec);
    end;

    var
        CorrectionDoc_GT: Record "BET FN Order Correction Header";
        CorrectionDocLine_GT: Record "BET FN Order Correction Line";
        ItemVariant_GT: Record "Item Variant";

    local procedure VerifyFashionAttributes(CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if "Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [FieldNo("Variant Code")]:
                if "Variant Code" <> '' then begin
                    ItemVariant_LT.Get("Item No.", "Variant Code");
                    "Size Run" := ItemVariant_LT."BET FN Size Run";
                    Size := ItemVariant_LT."BET FN Size";
                    Colour := ItemVariant_LT."BET FN Colour";
                    Validate("Size Run");
                    Validate(Size);
                    Validate(Colour);
                end else begin
                    Validate("Size Run", '');
                    Validate(Size, '');
                    Validate(Colour, '');
                end;
            (CalledByFieldNo_P = FieldNo("Size Run")) or
            (CalledByFieldNo_P = FieldNo(Size)) or
            (CalledByFieldNo_P = FieldNo(Colour)):
                if ("Size Run" <> '') and (Size <> '') and (Colour <> '') then begin
                    GetItemVariant(ItemVariant_LT, "Item No.", "Size Run", Size, Colour, true);
                    if ItemVariant_LT.Code <> "Variant Code" then
                        Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if "Variant Code" <> '' then
                        Validate("Variant Code", '');

        end;

        GetAlternativeVariant(CalledByFieldNo_P);
    end;

    local procedure GetItemVariant(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    local procedure GetAlternativeVariant(CalledByFieldNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
        CalledBySubstitute_P: Boolean;
    begin
        if "Substitute Item No." = '' then
            exit;
        CalledBySubstitute_P := (CalledByFieldNo_P = FieldNo("Substitute Size Run")) or
                                (CalledByFieldNo_P = FieldNo("Substitute Size")) or
                                (CalledByFieldNo_P = FieldNo("Substitute Colour"));

        case true of
            CalledByFieldNo_P in [FieldNo("Substitute Variant Code")]:
                if "Substitute Variant Code" <> '' then begin
                    ItemVariant_LT.Get("Substitute Item No.", "Substitute Variant Code");
                    "Substitute Size Run" := ItemVariant_LT."BET FN Size Run";
                    "Substitute Size" := ItemVariant_LT."BET FN Size";
                    "Substitute Colour" := ItemVariant_LT."BET FN Colour";
                    Validate("Substitute Size Run");
                    Validate("Substitute Size");
                    Validate("Substitute Colour");
                end else begin
                    Validate("Substitute Size Run", '');
                    Validate("Substitute Size", '');
                    Validate("Substitute Colour", '');
                end;
            CalledBySubstitute_P or
            (CalledByFieldNo_P = FieldNo("Size Run")) or
            (CalledByFieldNo_P = FieldNo(Size)) or
            (CalledByFieldNo_P = FieldNo(Colour)):
                begin

                    if ("Substitute Colour" = '') or ("Substitute Size Run" = '') or ("Substitute Size" = '') then begin
                        if "Substitute Variant Code" <> '' then
                            "Substitute Variant Code" := '';
                        if not CalledBySubstitute_P then
                            if Colour <> '' then
                                if ColoursAssigned_LT.Get("Substitute Item No.", Colour) then
                                    "Substitute Colour" := Colour;

                        if not CalledBySubstitute_P then
                            if "Size Run" <> '' then
                                if SizeRunsAssigned_LT.Get("Size Run", "Substitute Item No.") then
                                    "Substitute Size Run" := "Size Run";

                        if not CalledBySubstitute_P then begin
                            ItemVariant_LT.Reset();
                            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                            ItemVariant_LT.SetRange("Item No.", "Substitute Item No.");
                            ItemVariant_LT.SetRange("BET FN Size Run", "Substitute Size Run");
                            ItemVariant_LT.SetRange("BET FN Colour", "Substitute Colour");
                            ItemVariant_LT.SetRange("BET FN Size", Size);
                            if ItemVariant_LT.FindFirst() then
                                Validate("Substitute Size", ItemVariant_LT."BET FN Size");
                        end;
                    end;
                    if ("Substitute Size Run" <> '') and ("Substitute Size" <> '') and ("Substitute Colour" <> '') then begin
                        GetItemVariant(ItemVariant_LT, "Substitute Item No.", "Substitute Size Run", "Substitute Size", "Substitute Colour", true);
                        if ItemVariant_LT.Code <> "Substitute Variant Code" then
                            Validate("Substitute Variant Code", ItemVariant_LT.Code);
                    end else
                        if "Substitute Variant Code" <> '' then
                            Validate("Substitute Variant Code", '');

                end;
        end;
    end;

    procedure GetSingleFashionAttributes(var CorrectionDocumentLine_PT: Record "BET FN Order Correction Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAss_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        if CorrectionDocumentLine_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", CorrectionDocumentLine_PT."Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            CorrectionDocumentLine_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", CorrectionDocumentLine_PT."Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                CorrectionDocumentLine_PT.Validate(Colour, ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", CorrectionDocumentLine_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                CorrectionDocumentLine_PT.Validate("Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAss_LT.Reset();
                SizesAss_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAss_LT.Find('-') and (SizesAss_LT.Next() = 0) then
                    CorrectionDocumentLine_PT.Validate(Size, SizesAss_LT.Size);
            end;
        end;
    end;

    procedure GetSubSingleFashionAttributes(var CorrectionDocumentLine_PT: Record "BET FN Order Correction Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAss_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        if CorrectionDocumentLine_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", CorrectionDocumentLine_PT."Substitute Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            CorrectionDocumentLine_PT.Validate("Substitute Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", CorrectionDocumentLine_PT."Substitute Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                CorrectionDocumentLine_PT.Validate("Substitute Colour", ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", CorrectionDocumentLine_PT."Substitute Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                CorrectionDocumentLine_PT.Validate("Substitute Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAss_LT.Reset();
                SizesAss_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAss_LT.Find('-') and (SizesAss_LT.Next() = 0) then
                    CorrectionDocumentLine_PT.Validate("Substitute Size", SizesAss_LT.Size);
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeLookUpNo2(var BETFNOrderCorrectionLine: Record "BET FN Order Correction Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidateNo2(var BETFNOrderCorrectionLine: Record "BET FN Order Correction Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeLookUpSubstituteNo2(var BETFNOrderCorrectionLine: Record "BET FN Order Correction Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidateSubstituteNo2(var BETFNOrderCorrectionLine: Record "BET FN Order Correction Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
}

