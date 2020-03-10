tableextension 5407847 "Campaign Ext" extends Campaign
{
    // FN beterna FD 05.09.18  - Erweiterungen aus JF/ML
    //                         - Funktionen auf Trigger und Retail Action Mgt. ausgelagert

    fields
    {
        field(5079200; "Items included"; Integer)
        {
            CalcFormula = Count ("Retail Action Assigned" WHERE(Action = FIELD("No.")));
            Caption = 'Items included';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079201; "Editorial Date"; Date)
        {
            Caption = 'Editorial Date';
            Description = 'FN';
        }
        field(5079202; Circulation; Integer)
        {
            Caption = 'Circulation';
            Description = 'FN';
        }
        field(5079203; "Marketing Costs"; Decimal)
        {
            Caption = 'Marketing Costs';
            Description = 'FN';
        }
        field(5079204; "Action Type"; Option)
        {
            Caption = 'Action Type';
            Description = 'FN';
            OptionCaption = 'Theme of the month,Advertising,Promotion';
            OptionMembers = "Theme of the month",Advertising,Promotion;
        }
        field(5079205; "Price relevant"; Boolean)
        {
            Caption = 'Price relevant';
            Description = 'FN';
        }
        field(5079206; Matchcode; Code[20])
        {
            Caption = 'Matchcode';
            Description = 'FN';
        }
        field(5079207; "Advertising medium"; Option)
        {
            Caption = 'Advertising Material';
            Description = 'FN';
            OptionCaption = ' ,Flyer,Direct mailing,Poster,Promotion,Advertisment,Radio spot';
            OptionMembers = " ",Flyer,"Direct mailing",Poster,Promotion,Advertisment,"Radio spot";
        }
        field(5079208; "Action Reduction %"; Decimal)
        {
            Caption = 'Action Reduction %';
            DataClassification = ToBeClassified;
            Description = 'FN beterna FD 05.09.18';
            MinValue = 0;
        }
        field(5079209; "Rounded Prices"; Boolean)
        {
            Caption = 'Rounded Prices';
            DataClassification = ToBeClassified;
            Description = 'FN beterna FD 05.09.18';
        }
        field(5079210; "No. of Branches"; Integer)
        {
            CalcFormula = Count ("Campaign Location Schedule" WHERE("Campaign No." = FIELD("No."),
                                                                    Canceled = CONST(false)));
            Caption = 'No. of Branches';
            Description = 'FN beterna FD 05.09.18';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079211; Status; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            Description = 'FN beterna FD 05.09.18';
            Editable = false;
            OptionCaption = 'Open,Released,Finished';
            OptionMembers = Open,Released,Finished;
        }
        field(5079212; "Action Price Type"; Option)
        {
            Caption = 'Action Price Type';
            DataClassification = ToBeClassified;
            Description = 'FN beterna FD 05.09.18';
            OptionCaption = ' ,Discount Action,Fixed Price';
            OptionMembers = " ","Discount Action","Fixed Price";
        }
    }

}
