/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407648 "BET FN Rslts Chief Exectv Info"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Caption = 'Results Chief Executive Info';
    DataClassification = CustomerContent;
    Access = Public;

    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Rec ID"; Integer)
        {
            Caption = 'Rec ID';
        }
        field(2; "Request ID"; Integer)
        {
            Caption = 'Request ID';
        }
        field(3; "Item Category"; Code[20])
        {
            Caption = 'Item Category';
        }
        field(4; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
        }
        field(5; "Line Type"; Enum "BET FN Rslts Chief ExectI LT")
        {
            Caption = 'Line Type';
        }
        field(6; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(100; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(101; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(102; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(103; "Cost Amount New"; Decimal)
        {
            Caption = 'Cost Amount New';
        }
        field(104; "Cost Amount Old"; Decimal)
        {
            Caption = 'Cost Amount Old';
        }
        field(105; "Gross Sales Amount New"; Decimal)
        {
            Caption = 'Gross Sales Amount';
        }
        field(106; "Gross Sales Amount Old"; Decimal)
        {
            Caption = 'Gross Sales Amount Old';
        }
        field(107; "Average Gross Sales Price"; Decimal)
        {
            Caption = 'Sale Average Gross Price';
        }
        field(108; "Gross Profit"; Decimal)
        {
            Caption = 'Gross Profit';
        }
        field(109; LUG; Decimal)
        {
            Caption = 'LUG';
        }
        field(110; "Success Figure"; Decimal)
        {
            Caption = 'Success Figure';
        }
        field(111; "Quantity Old"; Decimal)
        {
            Caption = 'Quantity Old';
        }
        field(112; "Quantity New"; Decimal)
        {
            Caption = 'Quantity New';
        }
        field(201; "Size 1"; Code[10])
        {
            Caption = 'Size 1';
        }
        field(202; "Size 2"; Code[10])
        {
            Caption = 'Size 2';
        }
        field(203; "Size 3"; Code[10])
        {
            Caption = 'Size 3';
        }
        field(204; "Size 4"; Code[10])
        {
            Caption = 'Size 4';
        }
        field(205; "Size 5"; Code[10])
        {
            Caption = 'Size 5';
        }
        field(206; "Size 6"; Code[10])
        {
            Caption = 'Size 6';
        }
        field(207; "Size 7"; Code[10])
        {
            Caption = 'Size 7';
        }
        field(208; "Size 8"; Code[10])
        {
            Caption = 'Size 8';
        }
        field(209; "Size 9"; Code[10])
        {
            Caption = 'Size 9';
        }
        field(210; "Size 10"; Code[10])
        {
            Caption = 'Size 10';
        }
        field(211; "Size 11"; Code[10])
        {
            Caption = 'Size 11';
        }
        field(212; "Size 12"; Code[10])
        {
            Caption = 'Size 12';
        }
        field(213; "Size 13"; Code[10])
        {
            Caption = 'Size 13';
        }
        field(214; "Size 14"; Code[10])
        {
            Caption = 'Size 14';
        }
        field(215; "Size 15"; Code[10])
        {
            Caption = 'Size 15';
        }
        field(216; "Size 16"; Code[10])
        {
            Caption = 'Size 16';
        }
        field(217; "Size 17"; Code[10])
        {
            Caption = 'Size 17';
        }
        field(218; "Size 18"; Code[10])
        {
            Caption = 'Size 18';
        }
        field(219; "Size 19"; Code[10])
        {
            Caption = 'Size 19';
        }
        field(220; "Size 20"; Code[10])
        {
            Caption = 'Size 20';
        }
        field(300; "Quantity Total"; Decimal)
        {
            Caption = 'Quantity Total';
        }
        field(301; "Quantity 1"; Decimal)
        {
            Caption = 'Quantity 1';
        }
        field(302; "Quantity 2"; Decimal)
        {
            Caption = 'Quantity 2';
        }
        field(303; "Quantity 3"; Decimal)
        {
            Caption = 'Quantity 3';
        }
        field(304; "Quantity 4"; Decimal)
        {
            Caption = 'Quantity 4';
        }
        field(305; "Quantity 5"; Decimal)
        {
            Caption = 'Quantity 5';
        }
        field(306; "Quantity 6"; Decimal)
        {
            Caption = 'Quantity 6';
        }
        field(307; "Quantity 7"; Decimal)
        {
            Caption = 'Quantity 7';
        }
        field(308; "Quantity 8"; Decimal)
        {
            Caption = 'Quantity 8';
        }
        field(309; "Quantity 9"; Decimal)
        {
            Caption = 'Quantity 9';
        }
        field(310; "Quantity 10"; Decimal)
        {
            Caption = 'Quantity 10';
        }
        field(311; "Quantity 11"; Decimal)
        {
            Caption = 'Quantity 11';
        }
        field(312; "Quantity 12"; Decimal)
        {
            Caption = 'Quantity 12';
        }
        field(313; "Quantity 13"; Decimal)
        {
            Caption = 'Quantity 13';
        }
        field(314; "Quantity 14"; Decimal)
        {
            Caption = 'Quantity 14';
        }
        field(315; "Quantity 15"; Decimal)
        {
            Caption = 'Quantity 15';
        }
        field(316; "Quantity 16"; Decimal)
        {
            Caption = 'Quantity 16';
        }
        field(317; "Quantity 17"; Decimal)
        {
            Caption = 'Quantity 17';
        }
        field(318; "Quantity 18"; Decimal)
        {
            Caption = 'Quantity 18';
        }
        field(319; "Quantity 19"; Decimal)
        {
            Caption = 'Quantity 19';
        }
        field(320; "Quantity 20"; Decimal)
        {
            Caption = 'Quantity 20';
        }
    }

    keys
    {
        key(Key1; "Rec ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}