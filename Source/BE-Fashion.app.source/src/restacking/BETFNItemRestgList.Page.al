/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581070 "BET FN Item Restg List"
{
    Caption = 'Item Restacking List';
    CardPageID = "BET FN Item Restg";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Item Restg Header";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Created Date field.';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Created Time field.';
                }
                field("Created by user"; Rec."Created by user")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Created by user field.';
                }
                field("Released Date"; Rec."Released Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Released Date field.';
                }
                field("Released Time"; Rec."Released Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Released Time field.';
                }
                field("Released by user"; Rec."Released by user")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Released by user field.';
                }
                field("Finished Date"; Rec."Finished Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Finished Date field.';
                }
                field("Finished Time"; Rec."Finished Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Finished Time field.';
                }
                field("Finished by user"; Rec."Finished by user")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Finished by user field.';
                }
            }
        }
    }

    actions
    {
    }
}

