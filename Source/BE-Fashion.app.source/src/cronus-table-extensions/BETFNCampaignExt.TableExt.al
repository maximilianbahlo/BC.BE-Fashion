/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407847 "BET FN Campaign Ext" extends Campaign
{
    // FN beterna FD 05.09.18  - Erweiterungen aus JF/ML
    //                         - Funktionen auf Trigger und Retail Action Mgt. ausgelagert

    fields
    {
        field(5079200; "BET FN Items Included"; Integer)
        {

            CalcFormula = Count("BET FN Retail Action Assigned" WHERE(Action = FIELD("No.")));
            Caption = 'Items included';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079201; "BET FN Editorial Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Editorial Date';
        }
        field(5079202; "BET FN Circulation"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Circulation';
        }
        field(5079203; "BET FN Marketing Costs"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Marketing Costs';
        }
        field(5079204; "BET FN Action Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Action Type';
            OptionCaption = 'Theme of the month,Advertising,Promotion';
            OptionMembers = "Theme of the month",Advertising,Promotion;
        }
        field(5079205; "BET FN Price Relevant"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Price relevant';
        }
        field(5079206; "BET FN Matchcode"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Matchcode';
        }
        field(5079207; "BET FN Advertising Medium"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Advertising Material';
            OptionCaption = ' ,Flyer,Direct mailing,Poster,Promotion,Advertisment,Radio spot';
            OptionMembers = " ",Flyer,"Direct mailing",Poster,Promotion,Advertisment,"Radio spot";
        }
        field(5079208; "BET FN Action Reduction Pctg"; Decimal)
        {
            Caption = 'Action Reduction %';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(5079209; "BET FN Rounded Prices"; Boolean)
        {

            Caption = 'Rounded Prices';
            DataClassification = CustomerContent;
        }
        field(5079210; "BET FN No Of Branches"; Integer)
        {
            CalcFormula = Count("BET FN Campaign Location Sched" WHERE("Campaign No." = FIELD("No."),
                                                                    Canceled = CONST(false)));
            Caption = 'No. of Branches';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079211; "BET FN Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            Editable = false;
            OptionCaption = 'Open,Released,Finished';
            OptionMembers = Open,Released,Finished;
        }
        field(5079212; "BET FN Action Price Type"; Option)
        {
            Caption = 'Action Price Type';
            DataClassification = CustomerContent;
            OptionCaption = ' ,Discount Action,Fixed Price';
            OptionMembers = " ","Discount Action","Fixed Price";
        }
    }

}
