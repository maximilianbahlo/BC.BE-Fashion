/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
table 5079304 "BET FN Mobile Item Info"
{
    DataClassification = CustomerContent;
    TableType = Temporary;
    Caption = 'Item Information';

    fields
    {
        field(1; "Info Code"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Info Code';
        }
        field(2; "EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(4; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(5; "Colour Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(6; "Size Run Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
        }
        field(7; "Size Run Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Description';
        }
        field(8; "Size Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
        }
        field(9; "Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
        }
        field(10; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
        }
        field(11; "Item Description 2"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description 2';
        }
        field(12; "Material Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Material Code';
        }
        field(13; "Material Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Material Description';
        }
        field(14; "Brand Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
        }
        field(15; "Brand Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Description';
        }
        field(16; "Division Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Code';
        }
        field(17; "Division Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Description';
        }
        field(18; "Main Waregroup Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
        }
        field(19; "Main Waregroup Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Description';
        }
        field(20; "Item Category Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
        }
        field(21; "Item Category Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Description';
        }
        field(22; "Season Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
        }
        field(23; "Season Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Description';
        }
        field(24; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
        }
        field(25; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
        }
        field(26; "FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim1';
            CaptionClass = '12,1,1';
        }
        field(27; "FDim1 Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim1 Description';
            CaptionClass = '12,1,9';
        }
        field(28; "FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim2';
            CaptionClass = '12,2,1';
        }
        field(29; "FDim2 Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim2 Description';
            CaptionClass = '12,2,9';
        }
        field(30; "FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim3';
            CaptionClass = '12,3,1';
        }
        field(31; "FDim3 Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim3 Description';
            CaptionClass = '12,3,9';
        }
        field(32; "FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim4';
            CaptionClass = '12,4,1';
        }
        field(33; "FDim4 Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim4 Description';
            CaptionClass = '12,4,9';
        }
        field(34; "FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim5';
            CaptionClass = '12,5,1';
        }
        field(35; "FDim5 Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim5 Description';
            CaptionClass = '12,5,9';
        }
        field(36; "FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim6';
            CaptionClass = '12,6,1';
        }
        field(37; "FDim6 Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim6 Description';
            CaptionClass = '12,6,9';
        }
        field(38; "FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim7';
            CaptionClass = '12,7,1';
        }
        field(39; "FDim7 Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim7 Description';
            CaptionClass = '12,7,9';
        }
        field(40; "FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim8';
            CaptionClass = '12,8,1';
        }
        field(41; "FDim8 Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim8 Description';
            CaptionClass = '12,8,9';
        }
        field(42; "FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim9';
            CaptionClass = '12,9,1';
        }
        field(43; "FDim9 Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim9 Description';
            CaptionClass = '12,9,9';
        }
        field(44; "FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim10';
            CaptionClass = '12,10,1';
        }
        field(45; "FDim10 Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FDim10 Description';
            CaptionClass = '12,10,9';
        }
        field(46; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price';
        }
        field(47; "Inventory on Store"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory on Store';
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