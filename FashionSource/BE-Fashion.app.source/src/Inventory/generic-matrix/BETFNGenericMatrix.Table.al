/// <summary>
/// [generic-matrix]
/// Modules: 
/// </summary>
table 5079295 "BET FN Generic Matrix"
{
    Caption = 'Matrix Buffer';
    DataCaptionFields = "Item No.";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Line Type"; Enum "BET FN Gen Matrix Line Type")
        {
            Caption = 'Line Type';
            Editable = false;
            ToolTip = 'Specifies the value of the Line Type field.';
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the value of the Location Code field.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the value of the Item No. field.';
        }
        field(5; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            TableRelation = Item.Description;
            ToolTip = 'Specifies the value of the Item Description field.';
        }
        field(6; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned";
            ToolTip = 'Specifies the value of the Size Run Code field.';
        }
        field(7; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the value of the Colour Code field.';
        }
        field(8; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the value of the Colour Description field.';
        }
        field(9; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            ToolTip = 'Specifies the value of the Total Quantity field.';
        }
        field(100; "Size Line No."; Integer)
        {
            Caption = 'Size Line No.';
        }
        field(1001; "Field 1"; Code[10])
        {
            Caption = 'Size 1';
            ToolTip = 'Specifies the value of the Size 1 field.';
        }
        field(2001; "Selection of F01"; Integer)
        {
            Caption = 'S01';
            ToolTip = 'Specifies the value of the Selection of F01 field';
        }
        field(1002; "Field 2"; Code[10])
        {
            Caption = 'Size 2';
            ToolTip = 'Specifies the value of the Size 2 field.';
        }
        field(2002; "Selection of F02"; Integer)
        {
            Caption = 'S02';
            ToolTip = 'Specifies the value of the Selection of F02 field';
        }
        field(1003; "Field 3"; Code[10])
        {
            Caption = 'Size 3';
            ToolTip = 'Specifies the value of the Size 3 field.';
        }
        field(2003; "Selection of F03"; Integer)
        {
            Caption = 'S03';
            ToolTip = 'Specifies the value of the Selection of F03 field';
        }
        field(1004; "Field 4"; Code[10])
        {
            Caption = 'Size 4';
            ToolTip = 'Specifies the value of the Size 4 field.';
        }
        field(2004; "Selection of F04"; Integer)
        {
            Caption = 'S04';
            ToolTip = 'Specifies the value of the Selection of F04 field';
        }
        field(1005; "Field 5"; Code[10])
        {
            Caption = 'Size 5';
            ToolTip = 'Specifies the value of the Size 5 field.';
        }
        field(2005; "Selection of F05"; Integer)
        {
            Caption = 'S05';
            ToolTip = 'Specifies the value of the Selection of F05 field';
        }
        field(1006; "Field 6"; Code[10])
        {
            Caption = 'Size 6';
            ToolTip = 'Specifies the value of the Size 6 field.';
        }
        field(2006; "Selection of F06"; Integer)
        {
            Caption = 'S06';
            ToolTip = 'Specifies the value of the Selection of F06 field';
        }
        field(1007; "Field 7"; Code[10])
        {
            Caption = 'Size 7';
            ToolTip = 'Specifies the value of the Size 7 field.';
        }
        field(2007; "Selection of F07"; Integer)
        {
            Caption = 'S07';
            ToolTip = 'Specifies the value of the Selection of F07 field';
        }
        field(1008; "Field 8"; Code[10])
        {
            Caption = 'Size 8';
            ToolTip = 'Specifies the value of the Size 8 field.';
        }
        field(2008; "Selection of F08"; Integer)
        {
            Caption = 'S08';
            ToolTip = 'Specifies the value of the Selection of F08 field';
        }
        field(1009; "Field 9"; Code[10])
        {
            Caption = 'Size 9';
            ToolTip = 'Specifies the value of the Size 9 field.';
        }
        field(2009; "Selection of F09"; Integer)
        {
            Caption = 'S09';
            ToolTip = 'Specifies the value of the Selection of F09 field';
        }
        field(1010; "Field 10"; Code[10])
        {
            Caption = 'Size 10';
            ToolTip = 'Specifies the value of the Size 10 field.';
        }
        field(2010; "Selection of F10"; Integer)
        {
            Caption = 'S10';
            ToolTip = 'Specifies the value of the Selection of F10 field';
        }
        field(1011; "Field 11"; Code[10])
        {
            Caption = 'Size 11';
            ToolTip = 'Specifies the value of the Size 11 field.';
        }
        field(2011; "Selection of F11"; Integer)
        {
            Caption = 'S11';
            ToolTip = 'Specifies the value of the Selection of F11 field';
        }
        field(1012; "Field 12"; Code[10])
        {
            Caption = 'Size 12';
            ToolTip = 'Specifies the value of the Size 12 field.';
        }
        field(2012; "Selection of F12"; Integer)
        {
            Caption = 'S12';
            ToolTip = 'Specifies the value of the Selection of F12 field';
        }
        field(1013; "Field 13"; Code[10])
        {
            Caption = 'Size 13';
            ToolTip = 'Specifies the value of the Size 13 field.';
        }
        field(2013; "Selection of F13"; Integer)
        {
            Caption = 'S13';
            ToolTip = 'Specifies the value of the Selection of F13 field';
        }
        field(1014; "Field 14"; Code[10])
        {
            Caption = 'Size 14';
            ToolTip = 'Specifies the value of the Size 14 field.';
        }
        field(2014; "Selection of F14"; Integer)
        {
            Caption = 'S14';
            ToolTip = 'Specifies the value of the Selection of F14 field';
        }
        field(1015; "Field 15"; Code[10])
        {
            Caption = 'Size 15';
            ToolTip = 'Specifies the value of the Size 15 field.';
        }
        field(2015; "Selection of F15"; Integer)
        {
            Caption = 'S15';
            ToolTip = 'Specifies the value of the Selection of F15 field';
        }
        field(1016; "Field 16"; Code[10])
        {
            Caption = 'Size 16';
            ToolTip = 'Specifies the value of the Size 16 field.';
        }
        field(2016; "Selection of F16"; Integer)
        {
            Caption = 'S16';
            ToolTip = 'Specifies the value of the Selection of F16 field';
        }
        field(1017; "Field 17"; Code[10])
        {
            Caption = 'Size 17';
            ToolTip = 'Specifies the value of the Size 17 field.';
        }
        field(2017; "Selection of F17"; Integer)
        {
            Caption = 'S17';
            ToolTip = 'Specifies the value of the Selection of F17 field';
        }
        field(1018; "Field 18"; Code[10])
        {
            Caption = 'Size 18';
            ToolTip = 'Specifies the value of the Size 18 field.';
        }
        field(2018; "Selection of F18"; Integer)
        {
            Caption = 'S18';
            ToolTip = 'Specifies the value of the Selection of F18 field';
        }
        field(1019; "Field 19"; Code[10])
        {
            Caption = 'Size 19';
            ToolTip = 'Specifies the value of the Size 19 field.';
        }
        field(2019; "Selection of F19"; Integer)
        {
            Caption = 'S19';
            ToolTip = 'Specifies the value of the Selection of F19 field';
        }
        field(1020; "Field 20"; Code[10])
        {
            Caption = 'Size 20';
            ToolTip = 'Specifies the value of the Size 20 field.';
        }
        field(2020; "Selection of F20"; Integer)
        {
            Caption = 'S20';
            ToolTip = 'Specifies the value of the Selection of F20 field';
        }
        field(1021; "Field 21"; Code[10])
        {
            Caption = 'Size 21';
            ToolTip = 'Specifies the value of the Size 21 field.';
        }
        field(2021; "Selection of F21"; Integer)
        {
            Caption = 'S21';
            ToolTip = 'Specifies the value of the Selection of F21 field';
        }
        field(1022; "Field 22"; Code[10])
        {
            Caption = 'Size 22';
            ToolTip = 'Specifies the value of the Size 22 field.';
        }
        field(2022; "Selection of F22"; Integer)
        {
            Caption = 'S22';
            ToolTip = 'Specifies the value of the Selection of F22 field';
        }
        field(1023; "Field 23"; Code[10])
        {
            Caption = 'Size 23';
            ToolTip = 'Specifies the value of the Size 23 field.';
        }
        field(2023; "Selection of F23"; Integer)
        {
            Caption = 'S23';
            ToolTip = 'Specifies the value of the Selection of F23 field';
        }
        field(1024; "Field 24"; Code[10])
        {
            Caption = 'Size 24';
            ToolTip = 'Specifies the value of the Size 24 field.';
        }
        field(2024; "Selection of F24"; Integer)
        {
            Caption = 'S24';
            ToolTip = 'Specifies the value of the Selection of F24 field';
        }
        field(1025; "Field 25"; Code[10])
        {
            Caption = 'Size 25';
            ToolTip = 'Specifies the value of the Size 25 field.';
        }
        field(2025; "Selection of F25"; Integer)
        {
            Caption = 'S25';
            ToolTip = 'Specifies the value of the Selection of F25 field';
        }
        field(1026; "Field 26"; Code[10])
        {
            Caption = 'Size 26';
            ToolTip = 'Specifies the value of the Size 26 field.';
        }
        field(2026; "Selection of F26"; Integer)
        {
            Caption = 'S26';
            ToolTip = 'Specifies the value of the Selection of F26 field';
        }
        field(1027; "Field 27"; Code[10])
        {
            Caption = 'Size 27';
            ToolTip = 'Specifies the value of the Size 27 field.';
        }
        field(2027; "Selection of F27"; Integer)
        {
            Caption = 'S27';
            ToolTip = 'Specifies the value of the Selection of F27 field';
        }
        field(1028; "Field 28"; Code[10])
        {
            Caption = 'Size 28';
            ToolTip = 'Specifies the value of the Size 28 field.';
        }
        field(2028; "Selection of F28"; Integer)
        {
            Caption = 'S28';
            ToolTip = 'Specifies the value of the Selection of F28 field';
        }
        field(1029; "Field 29"; Code[10])
        {
            Caption = 'Size 29';
            ToolTip = 'Specifies the value of the Size 29 field.';
        }
        field(2029; "Selection of F29"; Integer)
        {
            Caption = 'S29';
            ToolTip = 'Specifies the value of the Selection of F29 field';
        }
        field(1030; "Field 30"; Code[10])
        {
            Caption = 'Size 30';
            ToolTip = 'Specifies the value of the Size 30 field.';
        }
        field(2030; "Selection of F30"; Integer)
        {
            Caption = 'S30';
            ToolTip = 'Specifies the value of the Selection of F30 field';
        }
        field(1031; "Field 31"; Code[10])
        {
            Caption = 'Size 31';
            ToolTip = 'Specifies the value of the Size 31 field.';
        }
        field(2031; "Selection of F31"; Integer)
        {
            Caption = 'S31';
            ToolTip = 'Specifies the value of the Selection of F31 field';
        }
        field(1032; "Field 32"; Code[10])
        {
            Caption = 'Size 32';
            ToolTip = 'Specifies the value of the Size 32 field.';
        }
        field(2032; "Selection of F32"; Integer)
        {
            Caption = 'S32';
            ToolTip = 'Specifies the value of the Selection of F32 field';
        }
        field(1033; "Field 33"; Code[10])
        {
            Caption = 'Size 33';
            ToolTip = 'Specifies the value of the Size 33 field.';
        }
        field(2033; "Selection of F33"; Integer)
        {
            Caption = 'S33';
            ToolTip = 'Specifies the value of the Selection of F33 field';
        }
        field(1034; "Field 34"; Code[10])
        {
            Caption = 'Size 34';
            ToolTip = 'Specifies the value of the Size 34 field.';
        }
        field(2034; "Selection of F34"; Integer)
        {
            Caption = 'S34';
            ToolTip = 'Specifies the value of the Selection of F34 field';
        }
        field(1035; "Field 35"; Code[10])
        {
            Caption = 'Size 35';
            ToolTip = 'Specifies the value of the Size 35 field.';
        }
        field(2035; "Selection of F35"; Integer)
        {
            Caption = 'S35';
            ToolTip = 'Specifies the value of the Selection of F35 field';
        }
        field(1036; "Field 36"; Code[10])
        {
            Caption = 'Size 36';
            ToolTip = 'Specifies the value of the Size 36 field.';
        }
        field(2036; "Selection of F36"; Integer)
        {
            Caption = 'S36';
            ToolTip = 'Specifies the value of the Selection of F36 field';
        }
        field(1037; "Field 37"; Code[10])
        {
            Caption = 'Size 37';
            ToolTip = 'Specifies the value of the Size 37 field.';
        }
        field(2037; "Selection of F37"; Integer)
        {
            Caption = 'S37';
            ToolTip = 'Specifies the value of the Selection of F37 field';
        }
        field(1038; "Field 38"; Code[10])
        {
            Caption = 'Size 38';
            ToolTip = 'Specifies the value of the Size 38 field.';
        }
        field(2038; "Selection of F38"; Integer)
        {
            Caption = 'S38';
            ToolTip = 'Specifies the value of the Selection of F38 field';
        }
        field(1039; "Field 39"; Code[10])
        {
            Caption = 'Size 39';
            ToolTip = 'Specifies the value of the Size 39 field.';
        }
        field(2039; "Selection of F39"; Integer)
        {
            Caption = 'S39';
            ToolTip = 'Specifies the value of the Selection of F39 field';
        }
        field(1040; "Field 40"; Code[10])
        {
            Caption = 'Size 40';
            ToolTip = 'Specifies the value of the Size 40 field.';
        }
        field(2040; "Selection of F40"; Integer)
        {
            Caption = 'S40';
            ToolTip = 'Specifies the value of the Selection of F40 field';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Colour, "Size Run")
        {
        }
        key(Key4; "Item No.", "Size Run", Colour)
        {
        }
    }
}