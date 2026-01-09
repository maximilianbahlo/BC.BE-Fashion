/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
table 5079321 "BET FN Label Print Job Line"
{
    Caption = 'Label Print Job Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Label Print Job Header" = r,
                      tabledata "BET FN Label Print Job Trkg Ln" = rd,
#pragma warning disable AL0432
                      tabledata "BET FN EAN" = r,
#pragma warning restore AL0432
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r;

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
            ToolTip = 'Specifies the Line No.';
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
            ToolTip = 'Specifies the number of the item a label has to be printed.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                CheckItemTrackingLinesExist(Rec, FieldCaption("Item No."));
                if "Item No." <> xRec."Item No." then begin
                    Validate("Variant Code", '');
                    if Item_LT.Get("Item No.") then begin
                        "Item Description" := Item_LT.Description;
                        "Item No. 2" := Item_LT."No. 2";
                    end
                    else begin
                        "Item Description" := '';
                        "Item No. 2" := '';
                    end;
                    GetSalesPrice(Rec);

                end;
            end;
        }
        field(9; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the variant of the item on the line.';
            trigger OnValidate()
            begin
                CheckItemTrackingLinesExist(Rec, FieldCaption("Variant Code"));
                BETFNLabelPrintJobMgt.VerifyFashionAttributes(Rec, FieldNo("Variant Code"));

                if Rec."Variant Code" <> xRec."Variant Code" then
                    Rec.GTIN := '';

                if Rec."Variant Code" <> '' then
                    GetGTIN(Rec);
            end;
        }
        field(10; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the colour of the item on the line.';
            trigger OnValidate()
            begin
                BETFNLabelPrintJobMgt.VerifyFashionAttributes(Rec, FieldNo(Colour));
            end;
        }
        field(11; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the size run of the item on the line.';
            trigger OnValidate()
            begin
                BETFNLabelPrintJobMgt.VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(12; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the size of the item on the line.';
            trigger OnValidate()
            begin
                BETFNLabelPrintJobMgt.VerifyFashionAttributes(Rec, FieldNo(Size));
            end;
        }
        field(13; "Print Size"; Code[10])
        {
            Caption = 'Print Size';
            ToolTip = 'Specifies the print description of the size that will be printed on the label.';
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
            ToolTip = 'Specifies the code of the location where the items exists.';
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
            ToolTip = 'Specifies the zone in which the item exists.';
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
            ToolTip = 'Specifies the bin in which the item exists.';
        }
        field(18; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
            ToolTip = 'Specifies the number of labels that should be printed.';
        }
        field(19; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the price for one unit on the line that will be printed on the label.';
        }
        field(20; "Label Price (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Label Price (LCY)';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the label price for one unit on the line that will be printed on the label.';
        }
        field(21; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the code for the currency of the sales price.';
        }
        field(22; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the description of the item in the line.';
        }
        field(23; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the description of the colour in the line.';
        }
        field(24; EAN; Code[20])
        {
            Caption = 'EAN';
            TableRelation = "BET FN EAN";
            ToolTip = 'Specifies the EAN';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by "GTIN Code", switch to the new field immediately.';
            ObsoleteTag = '26.3';

            trigger OnValidate()
            var
                EAN: Record "BET FN EAN";
                FashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
            begin
                if Rec.EAN <> xRec.EAN then
                    if Rec.EAN = '' then
                        Validate("Variant Code", '')
                    else begin
#pragma warning disable AL0432
                        FashionCheckMgt.CheckEANCode(Rec.EAN, true);
#pragma warning restore AL0432
                        EAN.Get(Rec.EAN);
                        EAN.TestField("EAN Type", EAN."EAN Type"::"Item Variant");
                        Validate("Item No.", EAN."Item No.");
                        Validate("Variant Code", EAN."Variant Code");
                    end;
            end;
        }
        field(26; GTIN; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the GTIN';

            trigger OnValidate()
            var
                ItemReference: Record "Item Reference";
                FashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
            begin
                if Rec.GTIN <> xRec.GTIN then
                    if Rec.GTIN = '' then
                        Rec.Validate("Variant Code", '')
                    else begin
                        FashionCheckMgt.CheckGTINCode(Rec.GTIN, true);

                        ItemReference.Reset();
                        ItemReference.BETFNSetGTINReferenceTypeFilter();
                        ItemReference.SetRange("Reference No.", Rec.GTIN);
                        ItemReference.FindFirst();  // must exist

                        ItemReference.TestField("Reference Type", ItemReference."Reference Type"::"BET FN GTIN");
                        Rec.Validate("Item No.", ItemReference."Item No.");
                        Rec.Validate("Variant Code", ItemReference."Variant Code");
                    end;
            end;
        }
        field(25; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
        }
        field(27; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number 2 of the item a label has to be printed.';
            trigger OnLookup()
            var
                Item: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item.Get("Item No.");
                    if Page.RunModal(0, Item) = Action::LookupOK then
                        Validate("Item No. 2", Item."No. 2");
                end
            end;

            trigger OnValidate()
            var
                Item: Record Item;
                NoIsNotUniqueErr: Label 'Item No. 2 %1 is not unique. Please ensure that Item No. 2 is unique before proceeding.', Comment = '%1: Item No. 2';
                NoItemFoundErr: Label 'No item found for Item No. 2 %1.', Comment = '%1: Item No. 2';
            begin
                if "Item No. 2" <> '' then
                    if "Item No. 2" <> xRec."Item No. 2" then begin
                        Item.Reset();
                        Item.SetCurrentKey("No. 2");
                        Item.SetRange("No. 2", "Item No. 2");
                        if Item.FindSet() then begin
                            if Item.Next() = 0 then
                                Validate("Item No.", Item."No.")
                            else
                                Error(NoIsNotUniqueErr, "Item No. 2");
                        end
                        else
                            Error(NoItemFoundErr, "Item No. 2");
                    end
            end;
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

    [Obsolete('#38558: replaced by GetGTIN, switch to the new procedure immediately.', '26.3')]
    local procedure GetEAN(var LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
    begin
        EAN_LT.Reset();
        EAN_LT.SetRange("Item No.", LabelPrintJobLine_PT."Item No.");
        EAN_LT.SetRange("Variant Code", LabelPrintJobLine_PT."Variant Code");
#pragma warning disable AL0432        
        OnBeforeFindEAN(EAN_LT, LabelPrintJobLine_PT);
#pragma warning restore AL0432
        if EAN_LT.FindFirst() then
            LabelPrintJobLine_PT.EAN := EAN_LT.Code;
    end;

    local procedure GetGTIN(var BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line")
    var
        ItemReference: Record "Item Reference";
    begin
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", BETFNLabelPrintJobLine."Item No.");
        ItemReference.SetRange("Variant Code", BETFNLabelPrintJobLine."Variant Code");
        ItemReference.BETFNSetGTINReferenceTypeFilter();

        OnBeforeFindGTIN(ItemReference, BETFNLabelPrintJobLine);

        if ItemReference.FindFirst() then
            BETFNLabelPrintJobLine.GTIN := ItemReference."Reference No.";
    end;

    local procedure GetSalesPrice(var LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
    var
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
    begin
        if CurrFieldNo <> 0 then
            LabelPrintJobMgt_LC.GetSalesPriceForLabelPrintJobLine(LabelPrintJobLine_PT);
    end;

    [Obsolete('#38558: replaced by OnBeforeFindGTIN, switch to the new event immediately.', '26.3')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnBeforeFindEAN(var EAN_PT: Record "BET FN EAN"; LabelPrintJobLine_PT: Record "BET FN Label Print Job Line")
#pragma warning restore AL0432    
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindGTIN(var ItemReference: Record "Item Reference"; BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line")
    begin
    end;
}

