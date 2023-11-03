/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
table 5079321 "BET FN Label Print Job Line"
{
    Caption = 'Label Print Job Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Label Print Job Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(3; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            DataClassification = CustomerContent;
        }
        field(4; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
        }
        field(5; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = CustomerContent;
        }
        field(6; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            DataClassification = CustomerContent;
        }
        field(7; "Source Subline No."; Integer)
        {
            Caption = 'Source Subline No.';
            DataClassification = CustomerContent;
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                CheckItemTrackingLinesExist(Rec, FieldCaption("Item No."));
                if "Item No." <> xRec."Item No." then begin
                    Validate("Variant Code", '');
                    if Item_LT.Get("Item No.") then
                        "Item Description" := Item_LT.Description
                    else
                        "Item Description" := '';
                    GetSalesPrice(Rec);
                end;
            end;
        }
        field(9; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ItemVariant_LT: Record "Item Variant";
                SizesAssigned_LT: Record "BET FN Sizes Assigned";
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
            begin
                CheckItemTrackingLinesExist(Rec, FieldCaption("Variant Code"));
                if "Variant Code" <> xRec."Variant Code" then
                    if ItemVariant_LT.Get("Item No.", "Variant Code") then begin
                        Colour := ItemVariant_LT."BET FN Colour";
                        ColoursAssigned_LT.Get("Item No.", Colour);
                        "Colour Description" := ColoursAssigned_LT."Colour Description";
                        "Size Run" := ItemVariant_LT."BET FN Size Run";
                        Size := ItemVariant_LT."BET FN Size";
                        SizesAssigned_LT.Get("Size Run", Size);
                        "Size Sequence" := SizesAssigned_LT.Sequence;
                        if SizesAssigned_LT."Print Size" <> '' then
                            "Print Size" := SizesAssigned_LT."Print Size"
                        else
                            "Print Size" := Size;

                        if not CalledFromEANValidation_G then
                            GetEAN(Rec);
                        GetSalesPrice(Rec);
                    end else begin
                        Colour := '';
                        "Colour Description" := '';
                        "Size Run" := '';
                        Size := '';
                        "Size Sequence" := 0;
                        "Print Size" := '';
                        EAN := '';
                        "Unit Price" := 0;
                        "Label Price (LCY)" := 0;
                    end;
            end;
        }
        field(10; Colour; Code[35])
        {
            Caption = 'Colour Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(11; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(12; Size; Code[10])
        {
            Caption = 'Size Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(13; "Print Size"; Code[10])
        {
            Caption = 'Print Size';
            DataClassification = CustomerContent;
        }
        field(14; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionCaption = 'Open,Released,Printed';
            OptionMembers = Open,Released,Printed;
        }
        field(15; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;

            trigger OnValidate()
            begin
                if "Location Code" <> xRec."Location Code" then begin
                    "Zone Code" := '';
                    "Bin Code" := '';
                end;
            end;
        }
        field(16; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            DataClassification = CustomerContent;
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));

            trigger OnValidate()
            begin
                if "Zone Code" <> xRec."Zone Code" then
                    "Bin Code" := '';
            end;
        }
        field(17; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            DataClassification = CustomerContent;
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));
        }
        field(18; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(19; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(20; "Label Price (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Label Price (LCY)';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(21; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            DataClassification = CustomerContent;
            TableRelation = Currency;
        }
        field(22; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            DataClassification = CustomerContent;
        }
        field(23; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            DataClassification = CustomerContent;
        }
        field(24; EAN; Code[20])
        {
            Caption = 'EAN';
            DataClassification = CustomerContent;
            TableRelation = "BET FN EAN";

            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
            begin
                CalledFromEANValidation_G := true;
                if EAN <> xRec.EAN then
                    if EAN = '' then
                        Validate("Item No.", '')
                    else begin
                        EAN_LT.Get(EAN);
                        Validate("Item No.", EAN_LT."Item No.");
                        Validate("Variant Code", EAN_LT."Variant Code");
                    end;

                CalledFromEANValidation_G := false;
            end;
        }
        field(25; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Location Code", "Zone Code", "Bin Code", "Item No.", Colour, "Size Run", "Size Sequence", Size)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
    begin
        TestField(Status, Status::Open);

        LabelPrintJobTrackingLine_LT.Reset();
        LabelPrintJobTrackingLine_LT.SetRange("Document No.", "Document No.");
        LabelPrintJobTrackingLine_LT.SetRange("Document Line No.", "Line No.");
        LabelPrintJobTrackingLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
    begin
        LabelPrintJobHeader_LT.Get("Document No.");
        LabelPrintJobHeader_LT.TestField(Status, Status::Open);
        "Location Code" := LabelPrintJobHeader_LT."Location Code";
        "Currency Code" := LabelPrintJobHeader_LT."Currency Code";
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    var
        CalledFromEANValidation_G: Boolean;

    local procedure CheckItemTrackingLinesExist(LabelPrintJobLine_PT: Record "BET FN Label Print Job Line"; FieldCaption_P: Text)
    var
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
        CantModifyErr: Label 'You can not modify the %1 in these label print job line. There are already tracking lines.', Comment = '%1';
    begin
        LabelPrintJobTrackingLine_LT.Reset();
        LabelPrintJobTrackingLine_LT.SetRange("Document No.", LabelPrintJobLine_PT."Document No.");
        LabelPrintJobTrackingLine_LT.SetRange("Document Line No.", LabelPrintJobLine_PT."Line No.");
        if not LabelPrintJobTrackingLine_LT.IsEmpty() then
            Error(CantModifyErr, FieldCaption_P);
    end;

    local procedure CheckItemTrackingLinesQuantity(LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    var
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
        QuantityErr: Label 'The quantity of the assigned tracking lines must not be more than the quantity of the label print job line.';
    begin
        LabelPrintJobTrackingLine_LT.Reset();
        LabelPrintJobTrackingLine_LT.SetRange("Document No.", LabelPrintJobLine_PT."Document No.");
        LabelPrintJobTrackingLine_LT.SetRange("Document Line No.", LabelPrintJobLine_PT."Line No.");
        if not LabelPrintJobTrackingLine_LT.IsEmpty() then begin
            LabelPrintJobTrackingLine_LT.CalcSums(Quantity);
            if LabelPrintJobLine_PT.Quantity < LabelPrintJobTrackingLine_LT.Quantity then
                Error(QuantityErr);
        end;
    end;

    local procedure GetEAN(var LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    var
        EAN_LT: Record "BET FN EAN";
    begin
        EAN_LT.Reset();
        EAN_LT.SetRange("Item No.", LabelPrintJobLine_PT."Item No.");
        EAN_LT.SetRange("Variant Code", LabelPrintJobLine_PT."Variant Code");
        OnBeforeFindEAN(EAN_LT, LabelPrintJobLine_PT);
        if EAN_LT.FindFirst() then
            LabelPrintJobLine_PT.EAN := EAN_LT.Code;
    end;

    local procedure GetSalesPrice(var LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    var
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
    begin
        if CurrFieldNo <> 0 then
            LabelPrintJobMgt_LC.GetSalesPriceForLabelPrintJobLine(LabelPrintJobLine_PT);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindEAN(var EAN_PT: Record "BET FN EAN"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    begin
    end;
}

