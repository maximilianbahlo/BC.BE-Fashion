/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
table 5079322 "BET FN Label Print Job Trkg Ln"
{
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    Permissions = tabledata "BET FN Label Print Job Line" = r,
                      tabledata "Item" = r,
                      tabledata "Item Tracking Code" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Label Print Job Header";
        }
        field(2; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number of the tracking line.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the number of the item of the assigned label print job line.';
        }
        field(5; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the variant of the item of the assigned label print job line.';
        }
        field(6; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the colour of the item of the assigned label print job line.';
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the size run of the item of the assigned label print job line.';
        }
        field(8; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the size of the item of the assigned label print job line.';
        }
        field(9; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            ToolTip = 'Specifies the serial number associated with the line.';
            trigger OnValidate()
            begin
                CheckItemTracking(Rec);
            end;
        }
        field(10; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the lot number of the item being handled for the associated document line.';
            trigger OnValidate()
            begin
                CheckItemTracking(Rec);
            end;
        }
        field(11; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
            ToolTip = 'Specifies the number of labels that should be printed for this tracking line.';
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
        StatusTest();
    end;

    trigger OnInsert()
    begin
        InitTrackingLine(Rec);
    end;

    trigger OnModify()
    begin
        StatusTest();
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

    [Obsolete('#33526 Resolve warnings. Method will be replaced by "StatusTest", because of unused parameters.', '24.4')]
    local procedure TestStatus(LabelPrintJobTrackingLine_PT: Record "BET FN Label Print Job Trkg Ln")
    var
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
    begin
        LabelPrintJobLine_LT.Get("Document No.", "Document Line No.");
        LabelPrintJobLine_LT.TestField(Status, LabelPrintJobLine_LT.Status::Open);
    end;

    local procedure StatusTest()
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

    #region IntegrationEvents

    [IntegrationEvent(false, false)]
    local procedure OnSetTrackingInfoFromLabelPrintJobLine(var LabelPrintJobTrackingLine_PT: Record "BET FN Label Print Job Trkg Ln"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    begin
    end;

    #endregion IntegrationEvents
}

