/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
table 5079304 "BET FN Mobile Item Info"
{
    DataClassification = CustomerContent;
    TableType = Temporary;
    Caption = 'Item Information';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Info Code"; Integer)
        {
            Caption = 'Info Code';
        }
        field(2; "EAN Code"; Code[20])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the value of the EAN Code field.';
            NotBlank = true;
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the value of the Item No. field.';
        }
        field(4; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
        }
        field(5; "Colour Description"; Text[250])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the value of the Colour field.';
        }
        field(6; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run Code';
        }
        field(7; "Size Run Description"; Text[250])
        {
            Caption = 'Size Run Description';
            ToolTip = 'Specifies the value of the Size Run field.';
        }
        field(8; "Size Code"; Code[10])
        {
            Caption = 'Size Code';
            ToolTip = 'Specifies the value of the Size field.';
        }
        field(9; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the value of the Description field.';
        }
        field(10; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the value of the Item No. 2 field.';
        }
        field(11; "Item Description 2"; Text[100])
        {
            Caption = 'Item Description 2';
            ToolTip = 'Specifies the value of the Description 2 field.';
        }
        field(12; "Material Code"; Code[10])
        {
            Caption = 'Material Code';
        }
        field(13; "Material Description"; Text[100])
        {
            Caption = 'Material Description';
            ToolTip = 'Specifies the value of the Main Material field.';
        }
        field(14; "Brand Code"; Code[10])
        {
            Caption = 'Brand Code';
        }
        field(15; "Brand Description"; Text[100])
        {
            Caption = 'Brand Description';
            ToolTip = 'Specifies the value of the Brand field.';
        }
        field(16; "Division Code"; Code[10])
        {
            Caption = 'Division Code';
        }
        field(17; "Division Description"; Text[100])
        {
            Caption = 'Division Description';
            ToolTip = 'Specifies the value of the Division field.';
        }
        field(18; "Main Waregroup Code"; Code[10])
        {
            Caption = 'Main Waregroup Code';
        }
        field(19; "Main Waregroup Description"; Text[100])
        {
            Caption = 'Main Waregroup Description';
            ToolTip = 'Specifies the value of the Main Waregroup field.';
        }
        field(20; "Item Category Code"; Code[10])
        {
            Caption = 'Item Category Code';
        }
        field(21; "Item Category Description"; Text[100])
        {
            Caption = 'Item Category Description';
            ToolTip = 'Specifies the value of the Item Category field.';
        }
        field(22; "Season Code"; Code[10])
        {
            Caption = 'Season Code';
        }
        field(23; "Season Description"; Text[100])
        {
            Caption = 'Season Description';
            ToolTip = 'Specifies the value of the Season field.';
        }
        field(24; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the value of the Location field.';
        }
        field(25; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
        }
        field(26; FDim1; Code[20])
        {
            Caption = 'FDim1';
            CaptionClass = '12,1,1';
        }
        field(27; "FDim1 Description"; Text[100])
        {
            Caption = 'FDim1 Description';
            CaptionClass = '12,1,9';
            ToolTip = 'Specifies the Fashion Dimension 1.';
        }
        field(28; FDim2; Code[20])
        {
            Caption = 'FDim2';
            CaptionClass = '12,2,1';
        }
        field(29; "FDim2 Description"; Text[100])
        {
            Caption = 'FDim2 Description';
            CaptionClass = '12,2,9';
            ToolTip = 'Specifies the Fashion Dimension 2.';
        }
        field(30; FDim3; Code[20])
        {
            Caption = 'FDim3';
            CaptionClass = '12,3,1';
        }
        field(31; "FDim3 Description"; Text[100])
        {
            Caption = 'FDim3 Description';
            CaptionClass = '12,3,9';
            ToolTip = 'Specifies the Fashion Dimension 3.';
        }
        field(32; FDim4; Code[20])
        {
            Caption = 'FDim4';
            CaptionClass = '12,4,1';
        }
        field(33; "FDim4 Description"; Text[100])
        {
            Caption = 'FDim4 Description';
            CaptionClass = '12,4,9';
            ToolTip = 'Specifies the Fashion Dimension 4.';
        }
        field(34; FDim5; Code[20])
        {
            Caption = 'FDim5';
            CaptionClass = '12,5,1';
        }
        field(35; "FDim5 Description"; Text[100])
        {
            Caption = 'FDim5 Description';
            CaptionClass = '12,5,9';
            ToolTip = 'Specifies the Fashion Dimension 5.';
        }
        field(36; FDim6; Code[20])
        {
            Caption = 'FDim6';
            CaptionClass = '12,6,1';
        }
        field(37; "FDim6 Description"; Text[100])
        {
            Caption = 'FDim6 Description';
            CaptionClass = '12,6,9';
            ToolTip = 'Specifies the Fashion Dimension 6.';
        }
        field(38; FDim7; Code[20])
        {
            Caption = 'FDim7';
            CaptionClass = '12,7,1';
        }
        field(39; "FDim7 Description"; Text[100])
        {
            Caption = 'FDim7 Description';
            CaptionClass = '12,7,9';
            ToolTip = 'Specifies the Fashion Dimension 7.';
        }
        field(40; FDim8; Code[20])
        {
            Caption = 'FDim8';
            CaptionClass = '12,8,1';
        }
        field(41; "FDim8 Description"; Text[100])
        {
            Caption = 'FDim8 Description';
            CaptionClass = '12,8,9';
            ToolTip = 'Specifies the Fashion Dimension 8.';
        }
        field(42; FDim9; Code[20])
        {
            Caption = 'FDim9';
            CaptionClass = '12,9,1';
        }
        field(43; "FDim9 Description"; Text[100])
        {
            Caption = 'FDim9 Description';
            CaptionClass = '12,9,9';
            ToolTip = 'Specifies the Fashion Dimension 9.';
        }
        field(44; FDim10; Code[20])
        {
            Caption = 'FDim10';
            CaptionClass = '12,10,1';
        }
        field(45; "FDim10 Description"; Text[100])
        {
            Caption = 'FDim10 Description';
            CaptionClass = '12,10,9';
            ToolTip = 'Specifies the Fashion Dimension 10.';
        }
        field(46; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            ToolTip = 'Specifies the Unit Price.';
        }
        field(47; "Inventory on Store"; Decimal)
        {
            Caption = 'Inventory on Store';
            ToolTip = 'Specifies the quantity of the Inventory on your Store.';
        }
    }

    keys
    {
        key(Key1; "EAN Code")
        {
            Clustered = true;
        }
    }
}