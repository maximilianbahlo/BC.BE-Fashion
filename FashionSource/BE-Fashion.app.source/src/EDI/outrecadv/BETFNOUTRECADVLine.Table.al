/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232663 "BET FN OUT RECADV Line"
{

    Caption = 'OUT RECADV Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    ObsoleteState = Removed;
    ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
    ObsoleteTag = '25.5';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN OUT DESADV Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Position No."; Text[6])
        {
            Caption = 'Position No.';
            ToolTip = 'Specifies the Position No.';
        }
        field(1003; EAN; Text[13])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN.';
        }
        field(1004; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(1005; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
            ToolTip = 'Specifies the Customer Item No.';
        }
        field(1006; Size; Text[35])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the Size.';
        }
        field(1007; Colour; Text[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour.';
        }
        field(1008; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(1009; "Item Description"; Text[70])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
        }
        field(1010; "Order Quantity"; Text[15])
        {
            Caption = 'Order Quantity';
            ToolTip = 'Specifies the Order Quantity.';
        }
        field(1011; "Shipment Quantity"; Text[15])
        {
            Caption = 'Shipment Quantity';
            ToolTip = 'Specifies the Shipment Quantity.';
        }
        field(1012; "Accepted Quantity"; Text[15])
        {
            Caption = 'Accepted Quantity';
            ToolTip = 'Specifies the Accepted Quantity.';
        }
        field(1013; "Unit of Measure"; Text[3])
        {
            Caption = 'Unit of Measure';
            ToolTip = 'Specifies the Unit of Measure.';
        }
        field(1014; "Difference in Quantity"; Text[15])
        {
            Caption = 'Difference in Quantity';
            ToolTip = 'Specifies the Difference in Quantity.';
        }
        field(1015; "Difference in Quantity Type"; Text[3])
        {
            Caption = 'Difference in Quantity Type';
            ToolTip = 'Specifies the Difference in Quantity Type.';
        }
        field(1016; "Difference in Quantity Reason"; Text[3])
        {
            Caption = 'Difference in Quantity Reason';
            ToolTip = 'Specifies the Difference in Quantity Reason.';
        }
        field(1017; "Change Reason"; Text[3])
        {
            Caption = 'Change Reason';
        }
        field(1018; "Reversal Date"; Text[8])
        {
            Caption = 'Reversal Date';
        }
        field(1019; "Delivered Quantity"; Text[15])
        {
            Caption = 'Delivered Quantity';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}