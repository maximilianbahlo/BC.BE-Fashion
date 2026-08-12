/// <summary>
/// [customer-block]
/// Modules: 
/// </summary>
page 5232580 "BET FN Cust Blk Chglog Entrs"
{
    AccessByPermission = tabledata "BET FN Customer Block Reason" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Cust. Block Changelog Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Customer Blk Chglog Ent";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Customer No."; Rec."Customer No.")
                {
                }
                field("Bill-To Customer No."; Rec."Bill-To Customer No.")
                {
                }
                field("Old Value"; Rec."Old Value")
                {
                }
                field("New Value"; Rec."New Value")
                {
                }
                field("Changed By User"; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemModifiedBy))
                {
                    Caption = 'Modified by User';
                    ToolTip = 'Specifies the user who made the change.';
                }
                field("Changed At Datetime"; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Specifies the date and time when the change was made.';
                }
            }
        }
    }

    actions
    {
    }

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
}

