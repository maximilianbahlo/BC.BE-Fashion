/// <summary>
/// [generic-matrix]
/// Modules: 
/// </summary>
table 5079295 "BET FN Generic Matrix"
{
    Caption = 'Matrix Buffer';
    DataCaptionFields = "Item No.";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Line Type"; Enum "BET FN Gen Matrix Line Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            Editable = false;
        }
        field(3; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(4; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item';
            TableRelation = Item.Description;
        }
        field(5; "Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
            TableRelation = Item.Description;
        }
        field(6; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned";
        }
        field(7; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            ValidateTableRelation = false;
        }
        field(8; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(9; "Total Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Quantity';
        }
        field(100; "Size Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Line No.';
        }
        field(1001; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
        }
        field(2001; "Selection of F01"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S01';
        }
        field(1002; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(2002; "Selection of F02"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S02';
        }
        field(1003; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
        }
        field(2003; "Selection of F03"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S03';
        }
        field(1004; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
        }
        field(2004; "Selection of F04"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S04';
        }
        field(1005; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
        }
        field(2005; "Selection of F05"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S05';
        }
        field(1006; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
        }
        field(2006; "Selection of F06"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S06';
        }
        field(1007; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
        }
        field(2007; "Selection of F07"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S07';
        }
        field(1008; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
        }
        field(2008; "Selection of F08"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S08';
        }
        field(1009; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
        }
        field(2009; "Selection of F09"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S09';
        }
        field(1010; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
        }
        field(2010; "Selection of F10"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S10';
        }
        field(1011; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
        }
        field(2011; "Selection of F11"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S11';
        }
        field(1012; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
        }
        field(2012; "Selection of F12"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S12';
        }
        field(1013; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
        }
        field(2013; "Selection of F13"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S13';
        }
        field(1014; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
        }
        field(2014; "Selection of F14"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S14';
        }
        field(1015; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
        }
        field(2015; "Selection of F15"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S15';
        }
        field(1016; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
        }
        field(2016; "Selection of F16"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S16';
        }
        field(1017; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
        }
        field(2017; "Selection of F17"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S17';
        }
        field(1018; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
        }
        field(2018; "Selection of F18"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S18';
        }
        field(1019; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
        }
        field(2019; "Selection of F19"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S19';
        }
        field(1020; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
        }
        field(2020; "Selection of F20"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S20';
        }
        field(1021; "Field 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 21';
        }
        field(2021; "Selection of F21"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S21';
        }
        field(1022; "Field 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 22';
        }
        field(2022; "Selection of F22"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S22';
        }
        field(1023; "Field 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 23';
        }
        field(2023; "Selection of F23"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S23';
        }
        field(1024; "Field 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 24';
        }
        field(2024; "Selection of F24"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S24';
        }
        field(1025; "Field 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 25';
        }
        field(2025; "Selection of F25"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S25';
        }
        field(1026; "Field 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 26';
        }
        field(2026; "Selection of F26"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S26';
        }
        field(1027; "Field 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 27';
        }
        field(2027; "Selection of F27"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S27';
        }
        field(1028; "Field 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 28';
        }
        field(2028; "Selection of F28"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S28';
        }
        field(1029; "Field 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 29';
        }
        field(2029; "Selection of F29"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S29';
        }
        field(1030; "Field 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 30';
        }
        field(2030; "Selection of F30"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S30';
        }
        field(1031; "Field 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 31';
        }
        field(2031; "Selection of F31"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S31';
        }
        field(1032; "Field 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 32';
        }
        field(2032; "Selection of F32"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S32';
        }
        field(1033; "Field 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 33';
        }
        field(2033; "Selection of F33"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S33';
        }
        field(1034; "Field 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 34';
        }
        field(2034; "Selection of F34"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S34';
        }
        field(1035; "Field 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 35';
        }
        field(2035; "Selection of F35"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S35';
        }
        field(1036; "Field 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 36';
        }
        field(2036; "Selection of F36"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S36';
        }
        field(1037; "Field 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 37';
        }
        field(2037; "Selection of F37"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S37';
        }
        field(1038; "Field 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 38';
        }
        field(2038; "Selection of F38"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S38';
        }
        field(1039; "Field 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 39';
        }
        field(2039; "Selection of F39"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S39';
        }
        field(1040; "Field 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 40';
        }
        field(2040; "Selection of F40"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'S40';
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