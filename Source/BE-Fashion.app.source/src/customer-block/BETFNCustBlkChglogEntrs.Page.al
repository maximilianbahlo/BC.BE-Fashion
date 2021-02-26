/// <summary>
/// [customer-block]
/// Modules: 
/// </summary>
page 5232580 "BET FN Cust Blk Chglog Entrs"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Cust. Block Changelog Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Customer Blk Chglog Ent";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("Bill-To Customer No."; Rec."Bill-To Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-To Customer No.';
                }
                field("Old Value"; Rec."Old Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Old Value.';
                }
                field("New Value"; Rec."New Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Value.';
                }
                field("Changed By User"; Rec."Changed By User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the changing user.';
                }
                field("Changed At Datetime"; Rec."Changed At Datetime")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the changing timestamp.';
                }
            }
        }
    }

    actions
    {
    }
}

