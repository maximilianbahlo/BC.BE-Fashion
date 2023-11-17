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
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ToolTip = 'Specifies the Source Subtype.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the Customer No.';
                }
                field("Bill-To Customer No."; Rec."Bill-To Customer No.")
                {
                    ToolTip = 'Specifies the Bill-To Customer No.';
                }
                field("Old Value"; Rec."Old Value")
                {
                    ToolTip = 'Specifies the Old Value.';
                }
                field("New Value"; Rec."New Value")
                {
                    ToolTip = 'Specifies the New Value.';
                }
                field("Changed By User"; Rec."Changed By User")
                {
                    ToolTip = 'Specifies the changing user.';
                }
                field("Changed At Datetime"; Rec."Changed At Datetime")
                {
                    ToolTip = 'Specifies the changing timestamp.';
                }
            }
        }
    }

    actions
    {
    }
}

