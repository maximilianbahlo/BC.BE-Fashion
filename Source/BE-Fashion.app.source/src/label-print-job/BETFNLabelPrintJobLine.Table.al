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
            TableRelation = "BET FN Label Print Job Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(4; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(5; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(6; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
        }
        field(7; "Source Subline No."; Integer)
        {
            Caption = 'Source Subline No.';
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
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
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            begin
                CheckItemTrackingLinesExist(Rec, FieldCaption("Variant Code"));
                BETFNLabelPrintJobMgt.VerifyFashionAttributes(Rec, FieldNo("Variant Code"));

                if Rec."Variant Code" <> xRec."Variant Code" then
                    Rec.EAN := '';

                if Rec."Variant Code" <> '' then
                    GetEAN(Rec);
            end;
        }
        field(10; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));

            trigger OnValidate()
            begin
                BETFNLabelPrintJobMgt.VerifyFashionAttributes(Rec, FieldNo(Colour));
            end;
        }
        field(11; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));

            trigger OnValidate()
            begin
                BETFNLabelPrintJobMgt.VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(12; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));

            trigger OnValidate()
            begin
                BETFNLabelPrintJobMgt.VerifyFashionAttributes(Rec, FieldNo(Size));
            end;
        }
        field(13; "Print Size"; Code[10])
        {
            Caption = 'Print Size';
        }
        field(14; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Released,Printed';
            OptionMembers = Open,Released,Printed;
        }
        field(15; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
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
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));
        }
        field(18; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(19; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DecimalPlaces = 2 : 2;
        }
        field(20; "Label Price (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Label Price (LCY)';
            DecimalPlaces = 2 : 2;
        }
        field(21; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(22; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
        }
        field(23; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
        }
        field(24; EAN; Code[20])
        {
            Caption = 'EAN';
            TableRelation = "BET FN EAN";

            trigger OnValidate()
            var
                EAN: Record "BET FN EAN";
                FashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
            begin
                if Rec.EAN <> xRec.EAN then
                    if Rec.EAN = '' then
                        Validate("Variant Code", '')
                    else begin
                        FashionCheckMgt.CheckEANCode(Rec.EAN, true);
                        EAN.Get(Rec.EAN);
                        EAN.TestField("EAN Type", EAN."EAN Type"::"Item Variant");
                        Validate("Item No.", EAN."Item No.");
                        Validate("Variant Code", EAN."Variant Code");
                    end;
            end;
        }
        field(25; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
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
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";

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

