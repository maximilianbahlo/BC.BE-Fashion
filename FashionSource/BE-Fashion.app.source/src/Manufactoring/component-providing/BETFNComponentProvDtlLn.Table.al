/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407834 "BET FN Component Prov Dtl Ln"
{
    Caption = 'Comp. Providing Detail Line';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Comp.Prov.Detail.Lines";
    DrillDownPageId = "BET FN Comp.Prov.Detail.Lines";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Purchase Component Line" = rm;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Component Providing Hdr"."No.";
            ToolTip = 'Specifies the value of the Document No. field.';
        }
        field(2; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            ToolTip = 'Specifies the value of the Document Line No. field.';
        }
        field(3; "Line No."; Integer)
        {

            Caption = 'Line No.';
            ToolTip = 'Specifies the value of the Line No. field.';
        }
        field(10; "Purch. Comp. Document Type"; Enum "Purchase Document Type")
        {

            Caption = 'Purch. Comp. Document Type';
            ToolTip = 'Specifies the value of the Purch. Comp. Document Type field.';
        }
        field(11; "Purch. Comp. Document No."; Code[20])
        {

            Caption = 'Purch. Comp. Document No.';
            ToolTip = 'Specifies the value of the Purch. Comp. Document No. field.';
        }
        field(12; "Purch. Comp. Document Line No."; Integer)
        {

            Caption = 'Purch. Comp. Document Line No.';
            ToolTip = 'Specifies the value of the Purch. Comp. Document Line No. field.';
        }
        field(13; "Purch. Comp. Line No."; Integer)
        {

            Caption = 'Purch. Comp. Line No.';
            ToolTip = 'Specifies the value of the Purch. Comp. Line No. field.';
        }
        field(20; "Quantity Provided"; Decimal)
        {
            Caption = 'Quantity Provided';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the value of the Quantity Provided field.';
        }
        field(21; "Vendor Component Location Code"; Code[10])
        {
            Caption = 'Vendor Component Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Vendor Component Location Code.';
        }
        field(22; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the lot assigned for the provided quantity.';
            TableRelation = "Lot No. Information"."Lot No.";
        }
        field(23; "Additional Prov. Qty."; Decimal)
        {
            Caption = 'Additional Providing Quantity';
            DecimalPlaces = 0 : 5;
            BlankZero = true;
            ToolTip = 'Specifies the additional quantity assigned to this component providing detail line.';
        }
        field(24; "Posted Quantity"; Decimal)
        {
            Caption = 'Posted Quantity';
            DecimalPlaces = 0 : 5;
            BlankZero = true;
            ToolTip = 'Specifies the quantity from this detail line that has already been posted by transfer shipment.';
        }
        field(25; "Direct Provided Qty."; Decimal)
        {
            Caption = 'Direct Provided Quantity';
            DecimalPlaces = 0 : 5;
            BlankZero = true;
            ToolTip = 'Specifies the planned direct vendor-provided quantity assigned to this detail line.';
        }
        field(26; "Transfer Qty. Planned"; Decimal)
        {
            Caption = 'Transfer Quantity Planned';
            DecimalPlaces = 0 : 5;
            BlankZero = true;
            ToolTip = 'Specifies the planned transfer quantity assigned to this detail line.';
        }
        field(27; "Transfer Qty. Posted"; Decimal)
        {
            Caption = 'Transfer Quantity Posted';
            DecimalPlaces = 0 : 5;
            BlankZero = true;
            ToolTip = 'Specifies the transfer quantity from this detail line that has already been posted.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Purch. Comp. Document No.", "Purch. Comp. Document Type")
        { }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
    begin
        if PurchaseComponentLine_LT.Get("Purch. Comp. Document Type", "Purch. Comp. Document No.", "Purch. Comp. Document Line No.", "Purch. Comp. Line No.") then begin
            PurchaseComponentLine_LT."In Providing Document" := false;
            PurchaseComponentLine_LT.Modify();
        end;
    end;
}

