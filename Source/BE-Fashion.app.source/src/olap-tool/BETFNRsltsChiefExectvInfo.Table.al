#if ONPREM
/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
table 5407648 "BET FN Rslts Chief Exectv Info"
{
    // FN CLI 22.02.16 Objekt angelegt

    Caption = 'Results Chief Executive Info';

    fields
    {
        field(1; "Rec ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Rec ID';
        }
        field(2; "Request ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Request ID';
        }
        field(3; "Item Category"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category';
        }
        field(4; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
        }
        field(5; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Sales,Purchase,Inventory,Order,Profitability';
            OptionMembers = Sales,Purchase,Inventory,"Order",Profitability;
        }
        field(6; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(100; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(101; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(102; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
        }
        field(103; "Cost Amount New"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Amount New';
        }
        field(104; "Cost Amount Old"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Amount Old';
        }
        field(105; "Gross Sales Amount New"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Amount';
        }
        field(106; "Gross Sales Amount Old"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Amount Old';
        }
        field(107; "Average Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Average Gross Price';
        }
        field(108; "Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Profit';
        }
        field(109; LUG; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'LUG';
        }
        field(110; "Success Figure"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Success Figure';
        }
        field(111; "Quantity Old"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Old';
        }
        field(112; "Quantity New"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity New';
        }
        field(201; "Size 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
        }
        field(202; "Size 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(203; "Size 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
        }
        field(204; "Size 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
        }
        field(205; "Size 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
        }
        field(206; "Size 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
        }
        field(207; "Size 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
        }
        field(208; "Size 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
        }
        field(209; "Size 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
        }
        field(210; "Size 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
        }
        field(211; "Size 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
        }
        field(212; "Size 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
        }
        field(213; "Size 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
        }
        field(214; "Size 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
        }
        field(215; "Size 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
        }
        field(216; "Size 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
        }
        field(217; "Size 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
        }
        field(218; "Size 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
        }
        field(219; "Size 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
        }
        field(220; "Size 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
        }
        field(300; "Quantity Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Total';
        }
        field(301; "Quantity 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 1';
        }
        field(302; "Quantity 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 2';
        }
        field(303; "Quantity 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 3';
        }
        field(304; "Quantity 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 4';
        }
        field(305; "Quantity 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 5';
        }
        field(306; "Quantity 6"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 6';
        }
        field(307; "Quantity 7"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 7';
        }
        field(308; "Quantity 8"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 8';
        }
        field(309; "Quantity 9"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 9';
        }
        field(310; "Quantity 10"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 10';
        }
        field(311; "Quantity 11"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 11';
        }
        field(312; "Quantity 12"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 12';
        }
        field(313; "Quantity 13"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 13';
        }
        field(314; "Quantity 14"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 14';
        }
        field(315; "Quantity 15"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 15';
        }
        field(316; "Quantity 16"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 16';
        }
        field(317; "Quantity 17"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 17';
        }
        field(318; "Quantity 18"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 18';
        }
        field(319; "Quantity 19"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity 19';
        }
        field(320; "Quantity 20"; Decimal)
        {
            DataClassification = CustomerContent;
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
#endif
