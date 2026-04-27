namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;

table 5232596 "NOS Size Key Matrix"
{
    Caption = 'NOS Size Key Matrix';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number.';
        }
        field(2; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            ToolTip = 'Specifies the size run group.';
            TableRelation = "BET FN Size Run Group";
        }
        field(3; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run Code';
            ToolTip = 'Specifies the size run code.';
            TableRelation = "BET FN Size Runs Total" where("Size Run Group" = field("Size Run Group"));
        }
        field(11; Size01; Code[10])
        {
            Caption = 'Size01';
            ToolTip = 'Specifies the size code for column 1.';
        }
        field(12; Size02; Code[10])
        {
            Caption = 'Size02';
            ToolTip = 'Specifies the size code for column 2.';
        }
        field(13; Size03; Code[10])
        {
            Caption = 'Size03';
            ToolTip = 'Specifies the size code for column 3.';
        }
        field(14; Size04; Code[10])
        {
            Caption = 'Size04';
            ToolTip = 'Specifies the size code for column 4.';
        }
        field(15; Size05; Code[10])
        {
            Caption = 'Size05';
            ToolTip = 'Specifies the size code for column 5.';
        }
        field(16; Size06; Code[10])
        {
            Caption = 'Size06';
            ToolTip = 'Specifies the size code for column 6.';
        }
        field(17; Size07; Code[10])
        {
            Caption = 'Size07';
            ToolTip = 'Specifies the size code for column 7.';
        }
        field(18; Size08; Code[10])
        {
            Caption = 'Size08';
            ToolTip = 'Specifies the size code for column 8.';
        }
        field(19; Size09; Code[10])
        {
            Caption = 'Size09';
            ToolTip = 'Specifies the size code for column 9.';
        }
        field(20; Size10; Code[10])
        {
            Caption = 'Size10';
            ToolTip = 'Specifies the size code for column 10.';
        }
        field(21; Size11; Code[10])
        {
            Caption = 'Size11';
            ToolTip = 'Specifies the size code for column 11.';
        }
        field(22; Size12; Code[10])
        {
            Caption = 'Size12';
            ToolTip = 'Specifies the size code for column 12.';
        }
        field(23; Size13; Code[10])
        {
            Caption = 'Size13';
            ToolTip = 'Specifies the size code for column 13.';
        }
        field(24; Size14; Code[10])
        {
            Caption = 'Size14';
            ToolTip = 'Specifies the size code for column 14.';
        }
        field(25; Size15; Code[10])
        {
            Caption = 'Size15';
            ToolTip = 'Specifies the size code for column 15.';
        }
        field(26; Size16; Code[10])
        {
            Caption = 'Size16';
            ToolTip = 'Specifies the size code for column 16.';
        }
        field(27; Size17; Code[10])
        {
            Caption = 'Size17';
            ToolTip = 'Specifies the size code for column 17.';
        }
        field(28; Size18; Code[10])
        {
            Caption = 'Size18';
            ToolTip = 'Specifies the size code for column 18.';
        }
        field(29; Size19; Code[10])
        {
            Caption = 'Size19';
            ToolTip = 'Specifies the size code for column 19.';
        }
        field(30; Size20; Code[10])
        {
            Caption = 'Size20';
            ToolTip = 'Specifies the size code for column 20.';
        }
        field(101; Value01; Decimal)
        {
            Caption = 'Value01';
            ToolTip = 'Specifies the percentage for size 1.';
        }
        field(102; Value02; Decimal)
        {
            Caption = 'Value02';
            ToolTip = 'Specifies the percentage for size 2.';
        }
        field(103; Value03; Decimal)
        {
            Caption = 'Value03';
            ToolTip = 'Specifies the percentage for size 3.';
        }
        field(104; Value04; Decimal)
        {
            Caption = 'Value04';
            ToolTip = 'Specifies the percentage for size 4.';
        }
        field(105; Value05; Decimal)
        {
            Caption = 'Value05';
            ToolTip = 'Specifies the percentage for size 5.';
        }
        field(106; Value06; Decimal)
        {
            Caption = 'Value06';
            ToolTip = 'Specifies the percentage for size 6.';
        }
        field(107; Value07; Decimal)
        {
            Caption = 'Value07';
            ToolTip = 'Specifies the percentage for size 7.';
        }
        field(108; Value08; Decimal)
        {
            Caption = 'Value08';
            ToolTip = 'Specifies the percentage for size 8.';
        }
        field(109; Value09; Decimal)
        {
            Caption = 'Value09';
            ToolTip = 'Specifies the percentage for size 9.';
        }
        field(110; Value10; Decimal)
        {
            Caption = 'Value10';
            ToolTip = 'Specifies the percentage for size 10.';
        }
        field(111; Value11; Decimal)
        {
            Caption = 'Value11';
            ToolTip = 'Specifies the percentage for size 11.';
        }
        field(112; Value12; Decimal)
        {
            Caption = 'Value12';
            ToolTip = 'Specifies the percentage for size 12.';
        }
        field(113; Value13; Decimal)
        {
            Caption = 'Value13';
            ToolTip = 'Specifies the percentage for size 13.';
        }
        field(114; Value14; Decimal)
        {
            Caption = 'Value14';
            ToolTip = 'Specifies the percentage for size 14.';
        }
        field(115; Value15; Decimal)
        {
            Caption = 'Value15';
            ToolTip = 'Specifies the percentage for size 15.';
        }
        field(116; Value16; Decimal)
        {
            Caption = 'Value16';
            ToolTip = 'Specifies the percentage for size 16.';
        }
        field(117; Value17; Decimal)
        {
            Caption = 'Value17';
            ToolTip = 'Specifies the percentage for size 17.';
        }
        field(118; Value18; Decimal)
        {
            Caption = 'Value18';
            ToolTip = 'Specifies the percentage for size 18.';
        }
        field(119; Value19; Decimal)
        {
            Caption = 'Value19';
            ToolTip = 'Specifies the percentage for size 19.';
        }
        field(120; Value20; Decimal)
        {
            Caption = 'Value20';
            ToolTip = 'Specifies the percentage for size 20.';
        }
        field(200; Total; Decimal)
        {
            Caption = 'Total';
            ToolTip = 'Specifies the total percentage sum.';
        }
    }

    keys
    {
        key(PK; "Line No.")
        {
            Clustered = true;
        }
    }
}
