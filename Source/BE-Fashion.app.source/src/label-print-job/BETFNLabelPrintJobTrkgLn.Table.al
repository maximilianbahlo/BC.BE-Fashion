/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
table 5079322 "BET FN Label Print Job Trkg Ln"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Label Print Job Header";
        }
        field(2; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            DataClassification = CustomerContent;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item;
        }
        field(5; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(6; Colour; Code[35])
        {
            Caption = 'Colour Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(8; Size; Code[10])
        {
            Caption = 'Size Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(9; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CheckItemTracking(Rec);
            end;
        }
        field(10; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CheckItemTracking(Rec);
            end;
        }
        field(11; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestStatus(Rec);
    end;

    trigger OnInsert()
    begin
        InitTrackingLine(Rec);
    end;

    trigger OnModify()
    begin
        TestStatus(Rec);
    end;

    local procedure InitTrackingLine(var LabelPrintJobTrackingLine_PT: Record "BET FN Label Print Job Trkg Ln")
    var
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        Item_LT: Record Item;
        ItemTrackingCode_LT: Record "Item Tracking Code";
        ItemTrackingCodeNotSetupErr: Label 'The item tracking code %1 is not setup.', Comment = '%1';
    begin
        LabelPrintJobLine_LT.Get("Document No.", "Document Line No.");
        LabelPrintJobLine_LT.TestField(Status, LabelPrintJobLine_LT.Status::Open);
        Item_LT.Get(LabelPrintJobLine_LT."Item No.");
        Item_LT.TestField("Item Tracking Code");
        ItemTrackingCode_LT.Get(Item_LT."Item Tracking Code");
        if (not ItemTrackingCode_LT."SN Specific Tracking") and (not ItemTrackingCode_LT."Lot Specific Tracking") then
            Error(ItemTrackingCodeNotSetupErr, ItemTrackingCode_LT.Code);

        SetTrackingInfoFromLabelPrintJobLine(LabelPrintJobTrackingLine_PT, LabelPrintJobLine_LT);
    end;

    local procedure CheckItemTracking(var LabelPrintJobTrackingLine_PT: Record "BET FN Label Print Job Trkg Ln")
    var
        Item_LT: Record Item;
        ItemTrackingCode_LT: Record "Item Tracking Code";
    begin
        if LabelPrintJobTrackingLine_PT."Item No." = '' then
            InitTrackingLine(LabelPrintJobTrackingLine_PT);
        Item_LT.Get("Item No.");
        Item_LT.TestField("Item Tracking Code");
        ItemTrackingCode_LT.Get(Item_LT."Item Tracking Code");
        if LabelPrintJobTrackingLine_PT."Serial No." <> '' then
            ItemTrackingCode_LT.TestField("SN Specific Tracking");
        if LabelPrintJobTrackingLine_PT."Lot No." <> '' then
            ItemTrackingCode_LT.TestField("Lot Specific Tracking");
    end;

    local procedure TestStatus(LabelPrintJobTrackingLine_PT: Record "BET FN Label Print Job Trkg Ln")
    var
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
    begin
        LabelPrintJobLine_LT.Get("Document No.", "Document Line No.");
        LabelPrintJobLine_LT.TestField(Status, LabelPrintJobLine_LT.Status::Open);
    end;

    procedure SetTrackingInfoFromLabelPrintJobLine(var LabelPrintJobTrackingLine_PT: Record "BET FN Label Print Job Trkg Ln"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    begin
        LabelPrintJobTrackingLine_PT."Item No." := LabelPrintJobLine_PT."Item No.";
        LabelPrintJobTrackingLine_PT."Variant Code" := LabelPrintJobLine_PT."Variant Code";
        LabelPrintJobTrackingLine_PT.Colour := LabelPrintJobLine_PT.Colour;
        LabelPrintJobTrackingLine_PT."Size Run" := LabelPrintJobLine_PT."Size Run";
        LabelPrintJobTrackingLine_PT.Size := LabelPrintJobLine_PT.Size;
        OnSetTrackingInfoFromLabelPrintJobLine(LabelPrintJobTrackingLine_PT, LabelPrintJobLine_PT);
    end;

    local procedure "#####Publisher Events#####"()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetTrackingInfoFromLabelPrintJobLine(var LabelPrintJobTrackingLine_PT: Record "BET FN Label Print Job Trkg Ln"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    begin
    end;
}

